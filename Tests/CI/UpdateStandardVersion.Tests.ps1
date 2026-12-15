#Requires -Modules Pester

<#
.SYNOPSIS
    Fixture tests for tools/Update-StandardVersion.ps1.

.DESCRIPTION
    Verifies the restamp tool handles -WhatIf without writing, rewrites .NOTES
    fields and mirrored-test regex literals in place, preserves UTF-8 BOM and CRLF,
    leaves incidental lines alone, and returns non-zero for a missing root.

.NOTES
    File Name      : UpdateStandardVersion.Tests.ps1
    Author         : Carme99
    Prerequisite   : PowerShell 7.0+, Pester 5.7.1
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Update-StandardVersion tool contract' {
    BeforeAll {
        $script:repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        $script:tool = Join-Path $script:repoRoot 'tools/Update-StandardVersion.ps1'

        function New-UpdateFixture {
            $fixture = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-stamp-" + [guid]::NewGuid().ToString('N'))
            $scriptRel = 'scripts/utilities/UpdateProbe.ps1'
            $testRel = 'Tests/utilities/UpdateProbe.Tests.ps1'
            $scriptPath = Join-Path $fixture $scriptRel
            $testPath = Join-Path $fixture $testRel
            New-Item -ItemType Directory -Path (Split-Path -Parent $scriptPath), (Split-Path -Parent $testPath) -Force | Out-Null
            $scriptText = @(
                '<# .SYNOPSIS Fixture #>'
                '    Version    : 1.0.0'
                '    Date       : 2026-08-23'
                '# Version: 1.0.0 is incidental and must stay'
                'Date        : 2026-08-23'
            ) -join "`r`n"
            $testText = @(
                "#Requires -Modules Pester"
                "Should -Match 'Version\s*:\s*1\.0\.0'"
                "Should -Match 'Date\s*:\s*2026-08-23'"
                "// leaf trailing line"
            ) -join "`r`n"
            $utf8Bom = [System.Text.UTF8Encoding]::new($true)
            [System.IO.File]::WriteAllText($scriptPath, $scriptText, $utf8Bom)
            [System.IO.File]::WriteAllText($testPath, $testText, $utf8Bom)
            return [pscustomobject]@{ Root = $fixture; Script = $scriptPath; Test = $testPath }
        }

        function Invoke-UpdateTool {
            param([string[]]$Arguments)
            $output = & pwsh -NoProfile -File $script:tool @Arguments 2>&1 | Out-String
            [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $output }
        }
    }

    It "leaves files untouched under -WhatIf" {
        $fixture = New-UpdateFixture
        try {
            $beforeScript = [System.IO.File]::ReadAllBytes($fixture.Script)
            $beforeTest = [System.IO.File]::ReadAllBytes($fixture.Test)
            $run = Invoke-UpdateTool -Arguments @('-Path', $fixture.Root, '-FromVersion', '1.0.0', '-ToVersion', '2.5.0', '-FromDate', '2026-08-23', '-ToDate', '2027-01-15', '-WhatIf')
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match '2 file\(s\) matched'
            $run.Output | Should -Match '0 written'
            [System.IO.File]::ReadAllBytes($fixture.Script).Length | Should -Be $beforeScript.Length
            [System.IO.File]::ReadAllBytes($fixture.Test).Length | Should -Be $beforeTest.Length
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "rewrites notes and mirrored-test literals while preserving BOM, CRLF and incidental text" {
        $fixture = New-UpdateFixture
        try {
            $run = Invoke-UpdateTool -Arguments @('-Path', $fixture.Root, '-FromVersion', '1.0.0', '-ToVersion', '2.5.0', '-FromDate', '2026-08-23', '-ToDate', '2027-01-15')
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match '2 written'
            foreach ($path in @($fixture.Script, $fixture.Test)) {
                $bytes = [System.IO.File]::ReadAllBytes($path)
                $bytes[0] | Should -Be 0xEF
                $bytes[1] | Should -Be 0xBB
                $bytes[2] | Should -Be 0xBF
                $raw = [System.IO.File]::ReadAllText($path)
                $matchesLf = [regex]::Matches($raw, "(?<!`r)`n").Count
                $matchesLf | Should -Be 0
            }
            $scriptRaw = [System.IO.File]::ReadAllText($fixture.Script)
            $scriptRaw | Should -Match 'Version    : 2\.5\.0'
            $scriptRaw | Should -Match 'Date       : 2027-01-15'
            $scriptRaw | Should -Not -Match 'Version    : 1\.0\.0'
            $scriptRaw | Should -Not -Match 'Date       : 2026-08-23'
            $scriptRaw | Should -Match '# Version: 1\.0\.0 is incidental and must stay'
            $testRaw = [System.IO.File]::ReadAllText($fixture.Test)
            $testRaw.Contains('Version\s*:\s*2\.5\.0') | Should -BeTrue
            $testRaw.Contains('Date\s*:\s*2027-01-15') | Should -BeTrue
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "reports zero matches without modifying files" {
        $fixture = New-UpdateFixture
        try {
            $before = [System.IO.File]::ReadAllBytes($fixture.Script)
            $run = Invoke-UpdateTool -Arguments @('-Path', $fixture.Root, '-FromVersion', '9.9.9', '-ToVersion', '9.9.10', '-FromDate', '2020-01-01', '-ToDate', '2020-01-02')
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match '0 file\(s\) matched'
            [System.IO.File]::ReadAllBytes($fixture.Script).Length | Should -Be $before.Length
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "fails with a clear error when the repository root is missing" {
        $missing = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-missing-" + [guid]::NewGuid().ToString('N'))
        $run = Invoke-UpdateTool -Arguments @('-Path', $missing)
        $run.ExitCode | Should -Be 1
        $run.Output | Should -Match 'Repository root not found'
    }

    It "emits one -PassThru object per rewritten file" {
        $fixture = New-UpdateFixture
        try {
            $toolQuoted = $script:tool -replace "'", "''"
            $command = "& '$toolQuoted' -Path '$($fixture.Root)' -FromVersion '1.0.0' -ToVersion '2.5.0' -FromDate '2026-08-23' -ToDate '2027-01-15' -PassThru 6>`$null | Measure-Object | Select-Object -ExpandProperty Count"
            $output = & pwsh -NoProfile -Command $command 2>&1 | Out-String
            $LASTEXITCODE | Should -Be 0
            $output.Trim() | Should -Be '2'
        }
        finally {
            Remove-Item -LiteralPath $fixture.Root -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
