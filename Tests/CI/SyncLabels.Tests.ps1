#Requires -Modules Pester

<#
.SYNOPSIS
    Contract tests for tools/Sync-Labels.ps1 against a fake gh CLI.

.DESCRIPTION
    Verifies DryRun and -WhatIf previews make no label mutations and report a plan
    rather than a completed sync, real runs update drifted labels and create missing
    ones, and a failed gh mutation returns exit code 1.

.NOTES
    File Name      : SyncLabels.Tests.ps1
    Author         : Carme99
    Prerequisite   : PowerShell 7.0+, Pester 5.7.1, Linux shell
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Sync-Labels tool contract' -Skip:(-not $IsLinux) {
    BeforeAll {
        $script:repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path

        function New-SyncFixture {
            $fixture = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-sync-" + [guid]::NewGuid().ToString('N'))
            $toolsDir = Join-Path $fixture 'tools'
            $binDir = Join-Path $fixture 'bin'
            New-Item -ItemType Directory -Path $toolsDir, (Join-Path $fixture '.github'), $binDir -Force | Out-Null
            Copy-Item -LiteralPath (Join-Path $script:repoRoot 'tools/Sync-Labels.ps1') -Destination (Join-Path $toolsDir 'Sync-Labels.ps1')
            $catalog = [ordered]@{
                'bug'       = [ordered]@{ color = 'd73a49'; description = 'Bug' }
                'new-label' = [ordered]@{ color = '123456'; description = 'New Label' }
                'extra'     = [ordered]@{ color = 'abcdef'; description = 'Extra' }
            }
            $catalog | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $fixture '.github/labels.json') -Encoding utf8

            $ghPath = Join-Path $binDir 'gh'
            $ghScript = @'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$GH_LOG"
if [ "$1" = "label" ] && [ "$2" = "list" ]; then
  printf '%s\n' '[{"name":"bug","color":"d70a00","description":"Old Bug"},{"name":"new-label","color":"123456","description":"New Label"}]'
  exit 0
fi
if [ "$1" = "label" ] && { [ "$2" = "edit" ] || [ "$2" = "create" ]; }; then
  if [ -n "$GH_FAIL_ON" ] && [[ "$*" == *"$GH_FAIL_ON"* ]]; then
    echo "simulated gh failure" >&2
    exit 1
  fi
  exit 0
fi
exit 1
'@
            Set-Content -LiteralPath $ghPath -Value ($ghScript -replace "`r`n", "`n") -NoNewline -Encoding utf8
            & chmod +x $ghPath

            $log = Join-Path $fixture 'gh.log'
            return [pscustomobject]@{ Root = $fixture; Script = (Join-Path $toolsDir 'Sync-Labels.ps1'); Bin = $binDir; Log = $log }
        }

        function Invoke-Sync {
            param([object]$Fixture, [string[]]$Arguments, [string]$FailOn = '')
            $oldPath = $env:PATH
            $oldLog = $env:GH_LOG
            $oldFail = $env:GH_FAIL_ON
            try {
                $env:PATH = "$($Fixture.Bin):$oldPath"
                $env:GH_LOG = $Fixture.Log
                $env:GH_FAIL_ON = $FailOn
                $output = & pwsh -NoProfile -File $Fixture.Script @Arguments 2>&1 | Out-String
                $exit = $LASTEXITCODE
            }
            finally {
                $env:PATH = $oldPath
                $env:GH_LOG = $oldLog
                $env:GH_FAIL_ON = $oldFail
            }
            $logged = if (Test-Path -LiteralPath $Fixture.Log) { Get-Content -LiteralPath $Fixture.Log } else { @() }
            [pscustomobject]@{ ExitCode = $exit; Output = $output; Calls = @($logged) }
        }
    }

    It "reports a plan, not a completed sync, for DryRun and makes no mutations" {
        $fixture = New-SyncFixture
        try {
            $run = Invoke-Sync -Fixture $fixture -Arguments @('-DryRun')
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match 'Sync plan: 1 to create, 1 to update, 1 unchanged'
            $run.Output | Should -Match 'No changes were written'
            ($run.Output -match 'Sync complete') | Should -BeFalse
            ($run.Calls | Where-Object { $_ -match '^label (edit|create) ' }).Count | Should -Be 0
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "reports a plan under -WhatIf and makes no mutations" {
        $fixture = New-SyncFixture
        try {
            $run = Invoke-Sync -Fixture $fixture -Arguments @('-WhatIf')
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match 'Sync plan: 1 to create, 1 to update, 1 unchanged'
            $run.Output | Should -Match 'No changes were written'
            ($run.Output -match 'Sync complete') | Should -BeFalse
            ($run.Calls | Where-Object { $_ -match '^label (edit|create) ' }).Count | Should -Be 0
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "updates drifted labels, creates missing labels and exits 0" {
        $fixture = New-SyncFixture
        try {
            $run = Invoke-Sync -Fixture $fixture -Arguments @()
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match 'Sync complete: 1 created, 1 updated, 1 unchanged'
            ($run.Calls | Where-Object { $_ -match '^label edit bug --repo Carme99/bug-free-umbrella --color d73a49 --description Bug$' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '^label create extra --repo Carme99/bug-free-umbrella --color abcdef --description Extra$' }).Count | Should -Be 1
            ($run.Calls | Where-Object { $_ -match '^label edit new-label ' }).Count | Should -Be 0
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "returns exit 1 when a gh mutation fails" {
        $fixture = New-SyncFixture
        try {
            $run = Invoke-Sync -Fixture $fixture -Arguments @() -FailOn 'create extra'
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Failed to create extra'
            $run.Output | Should -Match 'Sync finished with 1 error'
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
