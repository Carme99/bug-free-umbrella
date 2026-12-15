#Requires -Modules Pester

<#
.SYNOPSIS
    Regression tests for CLI discovery and launcher edge cases.

.DESCRIPTION
    Guards exact -Name lookup semantics in Get-BUScript (no wildcard or prefix
    matching, no exception on bracket characters) and launcher handling of
    explicit -WhatIf:$false plus the interactive fallback's ShouldProcess guard.

.NOTES
    File Name      : CliAudit.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1, PowerShell 7.0+
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'CLI discovery and launcher audit fixes' {
    BeforeAll {
        $script:repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        $script:launcher = Join-Path $script:repoRoot 'Invoke-Umbrella.ps1'
        Import-Module (Join-Path $script:repoRoot 'src/BugFreeUmbrella/BugFreeUmbrella.psd1') -Force

        function New-LauncherFixture {
            $root = Join-Path ([System.IO.Path]::GetTempPath()) ('bu-launcher-fixture-' + [guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Path (Join-Path $root 'scripts/.catalog'), (Join-Path $root 'scripts/utilities') -Force | Out-Null
            Copy-Item -LiteralPath $script:launcher -Destination (Join-Path $root 'Invoke-Umbrella.ps1')
            $metadata = [ordered]@{
                version = '2.0.0'
                generated = '2026-12-15T00:00:00.0000000Z'
                totalScripts = 1
                scripts = @(
                    [ordered]@{
                        path = 'utilities/Probe.ps1'
                        name = 'Probe.ps1'
                        category = 'utilities'
                        synopsis = 'Probe script'
                        description = ''
                        tags = @()
                        parameters = @()
                        hasCmdletBinding = $true
                        requiresModules = @()
                        functionsExported = @()
                    }
                )
            }
            $metadata | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $root 'scripts/.catalog/metadata.json') -Encoding utf8
            Set-Content -LiteralPath (Join-Path $root 'scripts/utilities/Probe.ps1') -Encoding utf8 -Value @(
                '[CmdletBinding()]'
                'param()'
                "Write-Output 'PROBE-EXECUTED'"
            )
            return $root
        }

        function Invoke-FixtureLauncher {
            param([string]$Root, [string[]]$Arguments)
            $output = & pwsh -NoProfile -File (Join-Path $Root 'Invoke-Umbrella.ps1') @Arguments 2>&1 | Out-String
            [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $output }
        }
    }

    AfterAll {
        Remove-Module BugFreeUmbrella -ErrorAction SilentlyContinue
    }

    Context 'Get-BUScript -Name exact matching' {
        It 'does not prefix-match partial names' {
            $hits = @(Get-BUScript -Name 'Get-')
            $hits.Count | Should -Be 0 -Because '-Name is exact, not a prefix match'
        }

        It 'does not throw on wildcard metacharacters' {
            { Get-BUScript -Name '[A' } | Should -Not -Throw
            @(Get-BUScript -Name '[A').Count | Should -Be 0
        }

        It 'matches exact filenames case-insensitively with or without .ps1' {
            $catalog = Get-Content -LiteralPath (Join-Path $script:repoRoot 'scripts/.catalog/metadata.json') -Raw | ConvertFrom-Json
            $expected = @($catalog.scripts | Where-Object { ($_.name -replace '\.ps1$', '') -ieq 'Analyze-BuildPerformance' })
            $expected.Count | Should -BeGreaterThan 0
            @(Get-BUScript -Name 'Analyze-BuildPerformance').Count | Should -Be $expected.Count
            @(Get-BUScript -Name 'analyze-buildperformance.PS1').Count | Should -Be $expected.Count
        }

        It 'matches an exact leaf folder name only' {
            $catalog = Get-Content -LiteralPath (Join-Path $script:repoRoot 'scripts/.catalog/metadata.json') -Raw | ConvertFrom-Json
            $expected = @($catalog.scripts | Where-Object { @($_.path -split '/')[-2] -ieq 'avd' })
            $expected.Count | Should -BeGreaterThan 0
            $hits = @(Get-BUScript -Name 'avd')
            $hits.Count | Should -Be $expected.Count
            foreach ($hit in $hits) { @($hit.path -split '/')[-2] | Should -Be 'avd' }
        }
    }

    Context 'Launcher -WhatIf and completer fixes' {
        It 'executes the target when given explicit -WhatIf:$false' {
            $fixture = New-LauncherFixture
            try {
                $run = Invoke-FixtureLauncher -Root $fixture -Arguments @('-Name', 'Probe', '-Invoke', '-WhatIf:$false')
                $run.ExitCode | Should -Be 0
                $run.Output | Should -Match 'PROBE-EXECUTED'
                $run.Output | Should -Not -Match 'What if:'
            }
            finally {
                Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
            }
        }

        It 'previews and does not execute under -WhatIf' {
            $fixture = New-LauncherFixture
            try {
                $run = Invoke-FixtureLauncher -Root $fixture -Arguments @('-Name', 'Probe', '-Invoke', '-WhatIf')
                $run.ExitCode | Should -Be 0
                $run.Output | Should -Match '(?i)what if'
                $run.Output | Should -Not -Match 'PROBE-EXECUTED'
            }
            finally {
                Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
            }
        }

        It 'uses the unshadowed domain variable in category completer tooltips' {
            $source = Get-Content -LiteralPath $script:launcher -Raw
            $source | Should -Match '\$domain = \$_'
            $source | Should -Match '"\$domain - \$cnt scripts"'
            $source | Should -Not -Match '"\$_ - \$cnt scripts"'
        }

        It 'guards the interactive fallback when the target lacks ShouldProcess' {
            $source = Get-Content -LiteralPath $script:launcher -Raw
            $source | Should -Match "\[void\]\`$PSCmdlet\.ShouldProcess\(\`$fullPath, 'Invoke script'\)"
            $source | Should -Not -Match 'else \{ Write-Host \("\[\*\] Invoking: \{0\}" -f \$fullPath\) -ForegroundColor Cyan; try \{ & \$fullPath 2>&1'
        }
    }
}
