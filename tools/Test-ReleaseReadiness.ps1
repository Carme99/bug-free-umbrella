<#
.SYNOPSIS
    Validates release metadata, tag and version carriers before a release.

.DESCRIPTION
    Checks that the release version is consistent across CHANGELOG.md, the
    BugFreeUmbrella module manifest and the MCP server package manifest. When
    -Tag is supplied it must be a final vX.Y.Z tag matching the version, so
    prerelease tags cannot publish as stable releases. Also invokes
    Get-ReleaseNotes.ps1 to prove the changelog entry and release title extract
    cleanly. Throws on the first violation; returns a summary object on success.

.PARAMETER Version
    Release version in X.Y.Z form. Defaults to the latest CHANGELOG release heading.

.PARAMETER Tag
    Optional release tag (vX.Y.Z). Must match the resolved release version exactly.

.PARAMETER Root
    Repository root. Defaults to the parent directory of tools/.

.EXAMPLE
    PS C:\> .\tools\Test-ReleaseReadiness.ps1 -Tag v2.2.0

    Validates the v2.2.0 release metadata across all version carriers.

.EXAMPLE
    PS C:\> .\tools\Test-ReleaseReadiness.ps1

    Validates the latest CHANGELOG release without a tag (manual rehearsal).

.NOTES
    File Name   : Test-ReleaseReadiness.ps1
    Author      : Carme99
    Prerequisite: PowerShell 7.0+
    Version     : 1.0.0
    Date        : 2026-12-15
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$Version,

    [Parameter(Mandatory = $false)]
    [string]$Tag,

    [Parameter(Mandatory = $false)]
    [string]$Root
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($Root)) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
}

$changelogPath = Join-Path $Root 'CHANGELOG.md'
if (-not (Test-Path -LiteralPath $changelogPath)) {
    throw "CHANGELOG.md not found at $changelogPath"
}

$changelog = (Get-Content -LiteralPath $changelogPath -Raw) -replace "`r`n", "`n" -replace "`r", "`n"
$latestMatch = [regex]::Match($changelog, '(?m)^##\s*\[(?<ver>\d+\.\d+\.\d+)\]')
if (-not $latestMatch.Success) {
    throw "No release headings found in $changelogPath"
}
$latestVersion = $latestMatch.Groups['ver'].Value

if ([string]::IsNullOrWhiteSpace($Version)) {
    $Version = $latestVersion
}
elseif ($Version -notmatch '^\d+\.\d+\.\d+$') {
    throw "Version '$Version' must be plain X.Y.Z semver."
}

if ($Version -ne $latestVersion) {
    throw "Version $Version is not the latest CHANGELOG release (latest is $latestVersion)."
}

if (-not [string]::IsNullOrWhiteSpace($Tag)) {
    if ($Tag -notmatch '^v\d+\.\d+\.\d+$') {
        throw "Tag '$Tag' must be a final vX.Y.Z release tag (prerelease/build tags are not supported)."
    }
    if ($Tag -ne "v$Version") {
        throw "Tag '$Tag' does not match release version $Version."
    }
}

$notesScript = Join-Path $PSScriptRoot 'Get-ReleaseNotes.ps1'
if (-not (Test-Path -LiteralPath $notesScript)) {
    throw "Get-ReleaseNotes.ps1 not found at $notesScript"
}
$title = & $notesScript -Version $Version -ChangelogPath $changelogPath
if ([string]::IsNullOrWhiteSpace([string]$title)) {
    throw "Get-ReleaseNotes.ps1 returned no release title for $Version."
}
$title = ([string]$title).Trim()
if ($title -notmatch "^v$([regex]::Escape($Version))(\s|$)") {
    throw "Release title '$title' does not start with v$Version."
}

$manifestPath = Join-Path $Root 'src/BugFreeUmbrella/BugFreeUmbrella.psd1'
if (-not (Test-Path -LiteralPath $manifestPath)) {
    throw "Module manifest not found at $manifestPath"
}
$manifest = Import-PowerShellDataFile -Path $manifestPath
$manifestVersion = [string]$manifest.ModuleVersion
if ($manifestVersion -ne $Version) {
    throw "Module manifest version '$manifestVersion' does not match CHANGELOG version '$Version'."
}

$packagePath = Join-Path $Root 'mcp-server/package.json'
if (-not (Test-Path -LiteralPath $packagePath)) {
    throw "MCP package manifest not found at $packagePath"
}
$package = Get-Content -LiteralPath $packagePath -Raw | ConvertFrom-Json
$packageVersion = [string]$package.version
if ($packageVersion -ne $Version) {
    throw "mcp-server/package.json version '$packageVersion' does not match CHANGELOG version '$Version'."
}

$docsReadmePath = Join-Path $Root 'docs/README.md'
if (-not (Test-Path -LiteralPath $docsReadmePath)) {
    throw "docs/README.md not found at $docsReadmePath"
}
$docsReadme = Get-Content -LiteralPath $docsReadmePath -Raw
$docsMatch = [regex]::Match($docsReadme, '\*\*Current release:\*\*\s*\[v(?<ver>\d+\.\d+\.\d+)\b')
if (-not $docsMatch.Success) {
    throw "docs/README.md has no 'Current release' version link."
}
$docsVersion = $docsMatch.Groups['ver'].Value
if ($docsVersion -ne $Version) {
    throw "docs/README.md current release version '$docsVersion' does not match CHANGELOG version '$Version'."
}

$scriptCatalogPath = Join-Path $Root 'docs/Script-Catalog.md'
if (-not (Test-Path -LiteralPath $scriptCatalogPath)) {
    throw "docs/Script-Catalog.md not found at $scriptCatalogPath"
}
$scriptCatalog = Get-Content -LiteralPath $scriptCatalogPath -Raw
$catalogMatch = [regex]::Match($scriptCatalog, '\|\s*\*\*Latest Release\*\*\s*\|\s*\[v(?<ver>\d+\.\d+\.\d+)\b')
if (-not $catalogMatch.Success) {
    throw "docs/Script-Catalog.md has no 'Latest Release' version row."
}
$catalogVersion = $catalogMatch.Groups['ver'].Value
if ($catalogVersion -ne $Version) {
    throw "docs/Script-Catalog.md latest release version '$catalogVersion' does not match CHANGELOG version '$Version'."
}

$lockPath = Join-Path $Root 'mcp-server/package-lock.json'
if (-not (Test-Path -LiteralPath $lockPath)) {
    throw "MCP package lock not found at $lockPath"
}
# package-lock.json has a valid root package entry keyed by the empty string.
# ConvertFrom-Json's default PSObject conversion rejects empty property names;
# -AsHashtable supports them (available since PowerShell 6, official docs confirm).
$lock = Get-Content -LiteralPath $lockPath -Raw | ConvertFrom-Json -AsHashTable
$lockVersion = [string]$lock['version']
if ($lockVersion -ne $Version) {
    throw "mcp-server/package-lock.json version '$lockVersion' does not match CHANGELOG version '$Version'."
}
$lockRootVersion = ''
$lockPackages = $lock['packages']
if ($null -ne $lockPackages) {
    $rootPackage = $lockPackages['']
    if ($null -ne $rootPackage) {
        $lockRootVersion = [string]$rootPackage['version']
        if ($lockRootVersion -and $lockRootVersion -ne $Version) {
            throw "mcp-server/package-lock.json packages[''].version '$lockRootVersion' does not match CHANGELOG version '$Version'."
        }
    }
}

Write-Host "[+] Release readiness OK: v$Version — $title (module $manifestVersion, mcp $packageVersion, docs $docsVersion, catalog $catalogVersion, lock $lockVersion)" -ForegroundColor Green
[pscustomobject]@{
    Version              = $Version
    Tag                  = $Tag
    Title                = $title
    ChangelogVersion     = $latestVersion
    ModuleVersion        = $manifestVersion
    McpPackageVersion    = $packageVersion
    McpLockVersion       = $lockVersion
    DocsReadmeVersion    = $docsVersion
    ScriptCatalogVersion = $catalogVersion
}
