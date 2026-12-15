#Requires -Modules Pester

<#
.SYNOPSIS
    Pester tests for tools/Test-ReleaseReadiness.ps1.

.DESCRIPTION
    Verifies release version/tag validation and version-carrier parity across
    CHANGELOG.md, the module manifest and mcp-server/package.json using
    temporary fixture repositories.

.NOTES
    File Name      : ReleaseReadiness.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1, PowerShell 7.0+
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Test-ReleaseReadiness' {
    BeforeAll {
        $repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        $scriptPath = Join-Path $repoRoot 'tools/Test-ReleaseReadiness.ps1'

        function New-ReleaseFixture {
            param(
                [string]$ChangelogVersion = '2.2.0',
                [string]$ManifestVersion = '2.2.0',
                [string]$PackageVersion = '2.2.0',
                [string]$LockVersion = '2.2.0',
                [string]$LockRootVersion = '',
                [string]$DocsVersion = '2.2.0',
                [string]$CatalogVersion = '2.2.0'
            )
            if ([string]::IsNullOrWhiteSpace($LockRootVersion)) { $LockRootVersion = $LockVersion }

            $root = Join-Path ([IO.Path]::GetTempPath()) ('release-fixture-' + [guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Path (Join-Path $root 'src/BugFreeUmbrella'), (Join-Path $root 'mcp-server'), (Join-Path $root 'docs') -Force | Out-Null

            $changelog = @"
# Changelog

## [$ChangelogVersion] - 2026-12-20 - Aurora - Release Readiness

### Added

- A release-ready change.

---

## [2.1.0] - 2026-12-15 - Old - Previous Release

- Previous body.
"@
            Set-Content -LiteralPath (Join-Path $root 'CHANGELOG.md') -Value $changelog -Encoding utf8
            @"
@{
    ModuleVersion = '$ManifestVersion'
    GUID          = '7cc494cc-4523-4630-a69e-12b77001c0f0'
    RootModule    = 'BugFreeUmbrella.psm1'
}
"@ | Set-Content -LiteralPath (Join-Path $root 'src/BugFreeUmbrella/BugFreeUmbrella.psd1') -Encoding utf8
            @{ name = 'bug-free-umbrella-mcp'; version = $PackageVersion } | ConvertTo-Json |
                Set-Content -LiteralPath (Join-Path $root 'mcp-server/package.json') -Encoding utf8
            @{
                name = 'bug-free-umbrella-mcp'
                version = $LockVersion
                lockfileVersion = 3
                packages = @{ '' = @{ name = 'bug-free-umbrella-mcp'; version = $LockRootVersion } }
            } | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $root 'mcp-server/package-lock.json') -Encoding utf8
            "**Current release:** [v$DocsVersion `"Cascade`" - Release Safety and MCP Coverage](../CHANGELOG.md) · **Docs updated:** 2026-12-20" |
                Set-Content -LiteralPath (Join-Path $root 'docs/README.md') -Encoding utf8
            "| **Latest Release** | [v$CatalogVersion `"Cascade`" - Release Safety and MCP Coverage](../CHANGELOG.md) |" |
                Set-Content -LiteralPath (Join-Path $root 'docs/Script-Catalog.md') -Encoding utf8
            return $root
        }
    }

    AfterEach {
        if ($script:fixtureRoot -and (Test-Path -LiteralPath $script:fixtureRoot)) {
            Remove-Item -LiteralPath $script:fixtureRoot -Recurse -Force
        }
        $script:fixtureRoot = $null
    }

    It 'passes for the latest version without a tag (manual rehearsal)' {
        $script:fixtureRoot = New-ReleaseFixture
        $result = & $scriptPath -Root $script:fixtureRoot
        $result.Version | Should -Be '2.2.0'
        $result.Title | Should -Be 'v2.2.0 Aurora - Release Readiness'
        $result.ModuleVersion | Should -Be '2.2.0'
        $result.McpPackageVersion | Should -Be '2.2.0'
    }

    It 'passes with a matching final tag' {
        $script:fixtureRoot = New-ReleaseFixture
        $result = & $scriptPath -Root $script:fixtureRoot -Tag 'v2.2.0'
        $result.Tag | Should -Be 'v2.2.0'
    }

    It 'rejects prerelease and non-v tags' {
        $script:fixtureRoot = New-ReleaseFixture
        { & $scriptPath -Root $script:fixtureRoot -Tag 'v2.2.0-rc.1' } | Should -Throw '*final vX.Y.Z*'
        { & $scriptPath -Root $script:fixtureRoot -Tag '2.2.0' } | Should -Throw '*final vX.Y.Z*'
    }

    It 'rejects a tag that does not match the release version' {
        $script:fixtureRoot = New-ReleaseFixture
        { & $scriptPath -Root $script:fixtureRoot -Tag 'v2.1.0' } | Should -Throw '*does not match release version*'
    }

    It 'rejects a version that is not the latest changelog release' {
        $script:fixtureRoot = New-ReleaseFixture
        { & $scriptPath -Root $script:fixtureRoot -Version '2.1.0' } | Should -Throw '*not the latest CHANGELOG release*'
    }

    It 'rejects module manifest version drift' {
        $script:fixtureRoot = New-ReleaseFixture -ManifestVersion '2.1.0'
        { & $scriptPath -Root $script:fixtureRoot } | Should -Throw '*Module manifest version*does not match*'
    }

    It 'rejects MCP package version drift' {
        $script:fixtureRoot = New-ReleaseFixture -PackageVersion '2.0.0'
        { & $scriptPath -Root $script:fixtureRoot } | Should -Throw '*mcp-server/package.json version*does not match*'
    }

    It 'rejects MCP package-lock version drift' {
        $script:fixtureRoot = New-ReleaseFixture -LockVersion '2.0.0'
        { & $scriptPath -Root $script:fixtureRoot } | Should -Throw '*mcp-server/package-lock.json version*does not match*'
    }

    It 'rejects MCP package-lock root package version drift' {
        $script:fixtureRoot = New-ReleaseFixture -LockRootVersion '2.0.0'
        { & $scriptPath -Root $script:fixtureRoot } | Should -Throw '*packages*does not match*'
    }

    It 'rejects docs/README.md current-release drift' {
        $script:fixtureRoot = New-ReleaseFixture -DocsVersion '2.1.0'
        { & $scriptPath -Root $script:fixtureRoot } | Should -Throw '*docs/README.md current release version*does not match*'
    }

    It 'rejects docs/Script-Catalog.md latest-release drift' {
        $script:fixtureRoot = New-ReleaseFixture -CatalogVersion '2.1.0'
        { & $scriptPath -Root $script:fixtureRoot } | Should -Throw '*docs/Script-Catalog.md latest release version*does not match*'
    }

    It 'returns the validated docs and lockfile versions on success' {
        $script:fixtureRoot = New-ReleaseFixture
        $result = & $scriptPath -Root $script:fixtureRoot
        $result.McpLockVersion | Should -Be '2.2.0'
        $result.DocsReadmeVersion | Should -Be '2.2.0'
        $result.ScriptCatalogVersion | Should -Be '2.2.0'
    }

    It 'uses the latest changelog heading when no version is supplied' {
        $script:fixtureRoot = New-ReleaseFixture -ChangelogVersion '2.3.0' -ManifestVersion '2.3.0' -PackageVersion '2.3.0' -LockVersion '2.3.0' -DocsVersion '2.3.0' -CatalogVersion '2.3.0'
        $result = & $scriptPath -Root $script:fixtureRoot
        $result.Version | Should -Be '2.3.0'
        $result.Title | Should -Be 'v2.3.0 Aurora - Release Readiness'
    }
}
