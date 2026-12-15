#Requires -Modules Pester

<#
.SYNOPSIS
    Contract tests for .github/scripts/create-labels.ps1 against a fake gh CLI.

.DESCRIPTION
    Uses a temporary fixture catalog and an executable fake gh wrapper to verify
    that create-labels addresses an explicit repository, fetches existing labels
    once with the full limit, updates existing labels, creates missing ones, and
    makes no label API calls in DryRun mode.

.NOTES
    File Name      : CreateLabels.Tests.ps1
    Author         : Carme99
    Prerequisite   : PowerShell 7.0+, Pester 5.7.1, Linux shell
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'create-labels script contract' -Skip:(-not $IsLinux) {
    BeforeAll {
        $script:repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path

        function New-LabelsFixture {
            $fixture = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-labels-" + [guid]::NewGuid().ToString('N'))
            $scriptsDir = Join-Path $fixture '.github/scripts'
            $binDir = Join-Path $fixture 'bin'
            New-Item -ItemType Directory -Path $scriptsDir, $binDir -Force | Out-Null
            Copy-Item -LiteralPath (Join-Path $script:repoRoot '.github/scripts/create-labels.ps1') -Destination (Join-Path $scriptsDir 'create-labels.ps1')
            $catalog = [ordered]@{
                'bug'       = [ordered]@{ color = 'd73a49'; description = 'Bug' }
                'new-label' = [ordered]@{ color = '123456'; description = 'New Label' }
            }
            $catalog | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $fixture '.github/labels.json') -Encoding utf8

            $ghPath = Join-Path $binDir 'gh'
            $ghScript = @'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$GH_LOG"
if [ "$1" = "--version" ]; then echo "gh version 2.0.0"; exit 0; fi
if [ "$1" = "repo" ] && [ "$2" = "view" ]; then echo "Carme99/bug-free-umbrella"; exit 0; fi
if [ "$1" = "label" ] && [ "$2" = "list" ]; then
  printf '%s\n' '[{"name":"bug","color":"d73a49","description":"Bug"}]'
  exit 0
fi
if [ "$1" = "label" ] && [ "$2" = "edit" ] && [ -n "$GH_FAIL_EDIT" ]; then
  echo "HTTP 403 forbidden" >&2
  exit 1
fi
if [ "$1" = "label" ] && { [ "$2" = "edit" ] || [ "$2" = "create" ]; }; then exit 0; fi
exit 1
'@
            Set-Content -LiteralPath $ghPath -Value ($ghScript -replace "`r`n", "`n") -NoNewline -Encoding utf8
            & chmod +x $ghPath

            $log = Join-Path $fixture 'gh.log'
            return [pscustomobject]@{ Root = $fixture; Script = (Join-Path $scriptsDir 'create-labels.ps1'); Bin = $binDir; Log = $log }
        }

        function Invoke-CreateLabels {
            param([object]$Fixture, [string[]]$Arguments)
            $oldPath = $env:PATH
            $oldLog = $env:GH_LOG
            try {
                $env:PATH = "$($Fixture.Bin):$oldPath"
                $env:GH_LOG = $Fixture.Log
                $output = & pwsh -NoProfile -File $Fixture.Script @Arguments 2>&1 | Out-String
                $exit = $LASTEXITCODE
            }
            finally {
                $env:PATH = $oldPath
                $env:GH_LOG = $oldLog
            }
            $logged = if (Test-Path -LiteralPath $Fixture.Log) { Get-Content -LiteralPath $Fixture.Log } else { @() }
            [pscustomobject]@{ ExitCode = $exit; Output = $output; Calls = @($logged) }
        }
    }

    It "uses an explicit repo and full label list limit, updating existing labels and creating missing ones" {
        $fixture = New-LabelsFixture
        try {
            $run = Invoke-CreateLabels -Fixture $fixture -Arguments @('-Repo', 'Carme99/bug-free-umbrella')
            $run.ExitCode | Should -Be 0
            ($run.Calls | Where-Object { $_ -match '^label list --repo Carme99/bug-free-umbrella --limit 100 --json name,color,description$' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '^label edit bug --repo Carme99/bug-free-umbrella --color d73a49 --description Bug$' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '^label create new-label --repo Carme99/bug-free-umbrella --color 123456 --description New Label$' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '^label create bug ' }).Count | Should -Be 0
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "resolves the repo via gh repo view when -Repo is omitted" {
        $fixture = New-LabelsFixture
        try {
            $run = Invoke-CreateLabels -Fixture $fixture -Arguments @()
            $run.ExitCode | Should -Be 0
            ($run.Calls | Where-Object { $_ -match '^repo view --json nameWithOwner -q \.nameWithOwner$' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '^label list --repo Carme99/bug-free-umbrella --limit 100 ' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '--repo Carme99/bug-free-umbrella' }).Count | Should -Be 3
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "makes no repo/label mutations in DryRun mode" {
        $fixture = New-LabelsFixture
        try {
            $run = Invoke-CreateLabels -Fixture $fixture -Arguments @('-Repo', 'Carme99/bug-free-umbrella', '-DryRun')
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match 'DRY RUN'
            ($run.Calls | Where-Object { $_ -match '^label ' }).Count | Should -Be 0
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "counts failed label updates as errors and exits non-zero" {
        $fixture = New-LabelsFixture
        $oldFail = $env:GH_FAIL_EDIT
        try {
            $env:GH_FAIL_EDIT = '1'
            $run = Invoke-CreateLabels -Fixture $fixture -Arguments @('-Repo', 'Carme99/bug-free-umbrella')
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Error updating bug'
            $run.Output | Should -Match 'Errors:\s+1'
        }
        finally {
            $env:GH_FAIL_EDIT = $oldFail
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
