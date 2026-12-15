#Requires -Modules Pester

<#
.SYNOPSIS
    Validates Invoke-Umbrella.ps1 launcher behaviour in a child PowerShell process.

.DESCRIPTION
    Exercises listing, export (real and -WhatIf) and invocation -WhatIf so the
    launcher's exit codes and destructive-command previews are regression covered.

.NOTES
    File Name  : Launcher.Tests.ps1
    Prerequisite: PowerShell 7.0+, Pester 5.7.1
#>

Describe "Invoke-Umbrella launcher" -Tag 'CLI' {

    BeforeAll {
        $script:RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
        $script:Launcher = Join-Path $script:RepoRoot 'Invoke-Umbrella.ps1'
        function Invoke-Launcher {
            param([string[]]$Arguments)
            $rendered = & pwsh -NoProfile -File $script:Launcher @Arguments 2>&1 | Out-String
            [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $rendered }
        }
    }

    It "lists the named script and exits 0" {
        $run = Invoke-Launcher -Arguments @('-Name', 'Analyze-BuildPerformance', '-List')
        $run.ExitCode | Should -Be 0
        $run.Output | Should -Match 'Analyze-BuildPerformance'
    }

    It "does not create an exported file or claim success under -WhatIf" {
        $dest = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-export-whatif-" + [guid]::NewGuid().ToString('N') + '.ps1')
        try {
            $run = Invoke-Launcher -Arguments @('-Name', 'Analyze-BuildPerformance', '-Export', $dest, '-WhatIf')
            $run.ExitCode | Should -Be 0
            (Test-Path -LiteralPath $dest) | Should -BeFalse -Because "-WhatIf must not write anything"
            $run.Output | Should -Match '\[WhatIf\] Would export 1 script'
            ($run.Output -match '\[\+\] Exported') | Should -BeFalse -Because "-WhatIf must not report a completed export"
        }
        finally {
            Remove-Item -LiteralPath $dest -Force -ErrorAction SilentlyContinue
        }
    }

    It "exports a matching script to a directory and copies its contents" {
        $destDir = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-export-real-" + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
        try {
            $run = Invoke-Launcher -Arguments @('-Name', 'Analyze-BuildPerformance', '-Export', $destDir)
            $run.ExitCode | Should -Be 0
            $destFile = Join-Path $destDir 'Analyze-BuildPerformance.ps1'
            Test-Path -LiteralPath $destFile | Should -BeTrue
            $srcFile = Join-Path $script:RepoRoot 'scripts/automation/cicd/Analyze-BuildPerformance.ps1'
            (Get-FileHash -LiteralPath $destFile).Hash | Should -Be (Get-FileHash -LiteralPath $srcFile).Hash
            $run.Output | Should -Match '\[\+\] Exported 1 script\(s\)'
        }
        finally {
            Remove-Item -LiteralPath $destDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "honours -Invoke -WhatIf and exits 0 with a WhatIf preview" {
        $run = Invoke-Launcher -Arguments @('-Name', 'Test-AutopilotHardwareHashCsv', '-Invoke', '-WhatIf')
        $run.ExitCode | Should -Be 0
        $run.Output | Should -Match '(?i)what if'
        ($run.Output -match 'Invoke failed') | Should -BeFalse
    }
}
