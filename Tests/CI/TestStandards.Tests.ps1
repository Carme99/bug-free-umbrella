#Requires -Modules Pester

<#
.SYNOPSIS
    Meta-tests that prove tools/Test-Standards.ps1 fails closed on standards violations.

.DESCRIPTION
    Builds small isolated repository fixtures from a known conforming script/test
    pair, then mutates each fixture to assert the corresponding finding is raised
    and a non-zero exit code is returned. Guards against the checker silently
    passing when a rule is broken or crashing on single-script repositories.

.NOTES
    File Name      : TestStandards.Tests.ps1
    Author         : Carme99
    Prerequisite   : PowerShell 7.0+, Pester 5.7.1
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Test-Standards tool contract' {
    BeforeAll {
        $script:repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        $script:tool = Join-Path $script:repoRoot 'tools/Test-Standards.ps1'
        $script:sourceScriptRel = 'scripts/endpoints/devices/proactive-remediations/Check-DiskHealth/detect.ps1'
        $script:sourceTestRel = 'Tests/endpoints/devices/proactive-remediations/Check-DiskHealth/detect.Tests.ps1'

        function New-StandardsFixture {
            $fixture = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-standards-" + [guid]::NewGuid().ToString('N'))
            foreach ($rel in @($script:sourceScriptRel, $script:sourceTestRel)) {
                $dest = Join-Path $fixture $rel
                New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
                Copy-Item -LiteralPath (Join-Path $script:repoRoot $rel) -Destination $dest
            }
            return $fixture
        }

        function Invoke-StandardsTool {
            param([string]$Fixture)
            $output = & pwsh -NoProfile -File $script:tool -Root $Fixture -PassThru 2>&1 | Out-String
            [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = $output }
        }
    }

    It "passes a clean single-script fixture without crashing on scalar Count" {
        $fixture = New-StandardsFixture
        try {
            $run = Invoke-StandardsTool -Fixture $fixture
            $run.ExitCode | Should -Be 0
            $run.Output | Should -Match 'Standards check passed: 1 script\(s\), 0 findings'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "reports missing help fields and missing mirrored tests" {
        $fixture = New-StandardsFixture
        try {
            $scriptPath = Join-Path $fixture $script:sourceScriptRel
            $text = Get-Content -LiteralPath $scriptPath -Raw
            Set-Content -LiteralPath $scriptPath -Value ($text -replace '\.SYNOPSIS', '.NOPSIS') -NoNewline -Encoding utf8
            Remove-Item -LiteralPath (Join-Path $fixture $script:sourceTestRel) -Force
            $run = Invoke-StandardsTool -Fixture $fixture
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Help\.Synopsis'
            $run.Output | Should -Match 'Tests\.MissingMirror'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "reports version/date drift and an ungated destructive cmdlet" {
        $fixture = New-StandardsFixture
        try {
            $scriptPath = Join-Path $fixture $script:sourceScriptRel
            $text = Get-Content -LiteralPath $scriptPath -Raw
            $text = $text -replace 'Version    : 2\.0\.0', 'Version    : 1.0.0'
            $text = $text -replace 'Date       : 2026-09-16', 'Date       : 2020-01-01'
            $text += "`r`nRemove-Item -Path 'unused'`r`n"
            Set-Content -LiteralPath $scriptPath -Value $text -NoNewline -Encoding utf8
            $run = Invoke-StandardsTool -Fixture $fixture
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Notes\.Version'
            $run.Output | Should -Match 'Notes\.Date'
            $run.Output | Should -Match 'Structure\.ShouldProcess'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "reports encoding violations and orphan mirrored tests" {
        $fixture = New-StandardsFixture
        try {
            $scriptPath = Join-Path $fixture $script:sourceScriptRel
            $text = Get-Content -LiteralPath $scriptPath -Raw
            [System.IO.File]::WriteAllText($scriptPath, ($text -replace "`r`n", "`n"), [System.Text.UTF8Encoding]::new($false))
            $orphanDir = Join-Path $fixture 'Tests/utilities'
            New-Item -ItemType Directory -Path $orphanDir -Force | Out-Null
            Set-Content -LiteralPath (Join-Path $orphanDir 'Orphan.Tests.ps1') -Value '# orphan' -Encoding utf8
            $run = Invoke-StandardsTool -Fixture $fixture
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Encoding\.BOM'
            $run.Output | Should -Match 'Encoding\.CRLF'
            $run.Output | Should -Match 'Tests\.Orphan'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "rejects && syntax without a PowerShell 7 #Requires line" {
        $fixture = New-StandardsFixture
        try {
            $scriptPath = Join-Path $fixture $script:sourceScriptRel
            $text = Get-Content -LiteralPath $scriptPath -Raw
            $text = $text -replace "`r`nif \(\`$MyInvocation\.InvocationName", "`r`nif (`$true && `$false) { }`r`nif (`$MyInvocation.InvocationName"
            [System.IO.File]::WriteAllText($scriptPath, $text, [System.Text.UTF8Encoding]::new($true))
            $run = Invoke-StandardsTool -Fixture $fixture
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Compat\.PS7Token'
            $run.Output | Should -Match 'AndAnd'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    It "rejects ?? syntax when #Requires -Version 5.1 does not opt into PowerShell 7" {
        $fixture = New-StandardsFixture
        try {
            $scriptPath = Join-Path $fixture $script:sourceScriptRel
            $text = Get-Content -LiteralPath $scriptPath -Raw
            $text = "#Requires -Version 5.1`r`n" + $text + "`r`n`$q = `$null ?? 1`r`n"
            [System.IO.File]::WriteAllText($scriptPath, $text, [System.Text.UTF8Encoding]::new($true))
            $run = Invoke-StandardsTool -Fixture $fixture
            $run.ExitCode | Should -Be 1
            $run.Output | Should -Match 'Compat\.PS7Token'
            $run.Output | Should -Match 'QuestionQuestion'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
