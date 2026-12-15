<#
.SYNOPSIS
    Extracts a release title and notes from CHANGELOG.md.

.DESCRIPTION
    Reads the Keep-a-Changelog entry for the requested version, validates that the version
    is the latest release heading in the changelog, writes the entry body to an output file
    when -OutputPath is supplied, and returns the release title on stdout for release
    automation. Fails loudly when the version is absent, stale or empty.

.PARAMETER Version
    Semantic version to extract, without a leading v (for example 2.1.0).

.PARAMETER ChangelogPath
    Path to CHANGELOG.md. Defaults to the repository-root CHANGELOG.md beside tools/.

.PARAMETER OutputPath
    Optional path to write the extracted release-notes body. Parent directories are created.

.EXAMPLE
    PS C:\> .\Get-ReleaseNotes.ps1 -Version 2.1.0 -OutputPath release-notes.md
    Writes release notes for 2.1.0 and prints the release title.

.NOTES
    File Name  : Get-ReleaseNotes.ps1
    Author     : Carme99
    Prerequisite: PowerShell 7.0+
    Version    : 1.0.0
    Date       : 2026-12-15
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+\.\d+$')]
    [string]$Version,

    [Parameter(Mandatory = $false)]
    [string]$ChangelogPath,

    [Parameter(Mandatory = $false)]
    [string]$OutputPath
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($ChangelogPath)) {
    $ChangelogPath = Join-Path $PSScriptRoot '..' 'CHANGELOG.md'
}
if (-not (Test-Path -LiteralPath $ChangelogPath)) {
    throw "CHANGELOG not found at $ChangelogPath"
}

$changelog = (Get-Content -LiteralPath $ChangelogPath -Raw) -replace "`r`n", "`n" -replace "`r", "`n"
$headingPattern = '(?m)^##\s*\[(?<ver>\d+\.\d+\.\d+)\][^\r\n]*$'
$headings = [regex]::Matches($changelog, $headingPattern)
if ($headings.Count -eq 0) {
    throw "No release headings found in $ChangelogPath"
}

$latest = $headings[0].Groups['ver'].Value
if ($latest -ne $Version) {
    throw "Version $Version is not the latest CHANGELOG release (latest is $latest)."
}

$escaped = [regex]::Escape($Version)
$sectionPattern = "(?ms)^##\s*\[$escaped\][^\r\n]*\r?\n(?<body>.*?)(?=^##\s*\[|\z)"
$match = [regex]::Match($changelog, $sectionPattern)
if (-not $match.Success) {
    throw "No CHANGELOG section found for $Version"
}

$body = $match.Groups['body'].Value.Trim()
$body = ($body -replace '(?s)\r?\n---\s*$', '').Trim()
if ([string]::IsNullOrWhiteSpace($body)) {
    throw "CHANGELOG section for $Version is empty"
}

$heading = $headings[0].Value.Trim()
$name = ''
$named = [regex]::Match($heading, "^##\s*\[$escaped\]\s*-\s*\d{4}-\d{2}-\d{2}\s*-\s*(?<name>.+)$")
if ($named.Success) {
    $name = $named.Groups['name'].Value.Trim()
}
$title = if ($name) { "v$Version $name" } else { "v$Version" }

if ($OutputPath) {
    $parent = Split-Path -Parent $OutputPath
    if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    Set-Content -LiteralPath $OutputPath -Value $body -Encoding utf8
    Write-Host "[+] Wrote release notes for $title to $OutputPath"
}

Write-Output $title
