#Requires -Modules Pester

<#
.SYNOPSIS
    Pester tests for tools/Get-ReleaseNotes.ps1.

.DESCRIPTION
    Verifies changelog extraction behaviour used by the Release Module workflow:
    latest-version validation, title formatting, notes body boundaries and error handling.

.NOTES
    File Name      : ReleaseNotes.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Get-ReleaseNotes' {
    BeforeAll {
        $scriptPath = Join-Path $PSScriptRoot '../../tools/Get-ReleaseNotes.ps1'
        $fixture = @"
# Changelog

## [2.1.0] - 2026-12-15 - Aurora - Automation & Supply Chain

> Release summary line.

### Added

- New automation.

---

## [2.0.0] - 2026-01-01 - Old Release

Old notes.
"@
        $changelogPath = Join-Path $TestDrive 'CHANGELOG.md'
        Set-Content -LiteralPath $changelogPath -Value $fixture -Encoding utf8
    }

    It 'extracts the latest release title and notes body' {
        $out = Join-Path $TestDrive 'notes.md'
        $title = & $scriptPath -Version '2.1.0' -ChangelogPath $changelogPath -OutputPath $out
        $title | Should -Be 'v2.1.0 Aurora - Automation & Supply Chain'
        $notes = Get-Content -LiteralPath $out -Raw
        $notes | Should -Match '### Added'
        $notes | Should -Match 'New automation'
        $notes | Should -Not -Match '2\.0\.0'
        $notes | Should -Not -Match 'Old notes'
    }

    It 'throws when the requested version is not the latest release' {
        { & $scriptPath -Version '2.0.0' -ChangelogPath $changelogPath } | Should -Throw '*not the latest*'
    }

    It 'throws when the changelog has no matching release section' {
        $other = Join-Path $TestDrive 'OTHER.md'
        Set-Content -LiteralPath $other -Value "# Changelog`nNo releases here." -Encoding utf8
        { & $scriptPath -Version '2.1.0' -ChangelogPath $other } | Should -Throw '*No release headings*'
    }

    It 'handles headings without a codename suffix' {
        $plain = Join-Path $TestDrive 'PLAIN.md'
        Set-Content -LiteralPath $plain -Value "# Changelog`n`n## [1.0.0] - 2026-01-01`n`nBody." -Encoding utf8
        $title = & $scriptPath -Version '1.0.0' -ChangelogPath $plain
        $title | Should -Be 'v1.0.0'
    }

    It 'rejects a non-semver version argument' {
        { & $scriptPath -Version 'v2.1' -ChangelogPath $changelogPath } | Should -Throw
    }
}
