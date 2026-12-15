#Requires -Modules Pester

<#
.SYNOPSIS
    Pester tests guarding documentation counts and release version carriers.

.DESCRIPTION
    Derives script counts, documentation counts and release versions from the
    repository itself and verifies that README.md, docs/README.md,
    docs/Script-Catalog.md, CHANGELOG.md and the module/MCP manifests agree.
    Catches the drift where prose counts or version badges go stale after a
    script or release change.

.NOTES
    File Name      : DocumentationFacts.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1, PowerShell 7.0+
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Documentation facts and release carriers' {
    BeforeAll {
        $repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        function Read-RepoText {
            param([string]$RelativePath)
            Get-Content -LiteralPath (Join-Path $repoRoot $RelativePath) -Raw
        }
        $script:metadata = Read-RepoText 'scripts/.catalog/metadata.json' | ConvertFrom-Json
        $script:onDiskFiles = @(Get-ChildItem -Path (Join-Path $repoRoot 'scripts') -Recurse -Filter '*.ps1' -File)
        $script:domainCounts = @{}
        foreach ($file in $script:onDiskFiles) {
            $relative = [IO.Path]::GetRelativePath((Join-Path $repoRoot 'scripts'), $file.FullName) -replace '\\', '/'
            $domain = $relative.Split('/')[0]
            if (-not $script:domainCounts.ContainsKey($domain)) { $script:domainCounts[$domain] = 0 }
            $script:domainCounts[$domain]++
        }
    }

    Context 'Catalog invariants' {
        It 'on-disk, catalogued and excluded counts reconcile' {
            $script:metadata.totalScripts | Should -Be $script:metadata.scripts.Count
            $script:metadata.onDiskScripts | Should -Be $script:onDiskFiles.Count
            ($script:metadata.totalScripts + $script:metadata.excludedScripts) | Should -Be $script:metadata.onDiskScripts
            $script:metadata.totalScripts | Should -Be 381
            $script:metadata.onDiskScripts | Should -Be 566
        }
    }

    Context 'README and docs counts' {
        It 'README script summary matches the filesystem and catalog' {
            $readme = Read-RepoText 'README.md'
            $readme | Should -Match "$($script:metadata.onDiskScripts) PowerShell scripts on disk \($($script:metadata.totalScripts) catalogued\)"
        }

        It 'README domain tree counts match scripts on disk' {
            $readme = Read-RepoText 'README.md'
            $matches = [regex]::Matches($readme, '(?m)^\u251c\u2500\u2500\s+(?<domain>[a-z]+)/\s+#\s+(?<count>\d+)')
            $matches.Count | Should -Be 7
            foreach ($match in $matches) {
                $domain = $match.Groups['domain'].Value
                $expected = $script:domainCounts[$domain]
                $match.Groups['count'].Value | Should -Be "$expected" -Because "README tree must match scripts/$domain on disk"
            }
            # Last tree row uses the corner glyph instead of the branch glyph.
            $last = [regex]::Match($readme, '(?m)^\u2514\u2500\u2500\s+utilities/\s+#\s+(?<count>\d+)')
            $last.Success | Should -BeTrue
            $last.Groups['count'].Value | Should -Be "$($script:domainCounts['utilities'])"
        }

        It 'docs/README domain table counts match scripts on disk' {
            $docReadme = Read-RepoText 'docs/README.md'
            $matches = [regex]::Matches($docReadme, '(?m)^\|\s+\*\*(?<domain>[a-z]+)/\*\*\s+\((?<count>\d+) scripts?\)')
            $matches.Count | Should -Be 8
            foreach ($match in $matches) {
                $domain = $match.Groups['domain'].Value
                $expected = $script:domainCounts[$domain]
                $match.Groups['count'].Value | Should -Be "$expected" -Because "docs/README must match scripts/$domain on disk"
            }
            $docReadme | Should -Match "$($script:metadata.onDiskScripts) PowerShell scripts on disk \($($script:metadata.totalScripts) catalogued\)"
        }

        It 'README documentation page count matches docs/*.md' {
            $readme = Read-RepoText 'README.md'
            $expectedPages = @(Get-ChildItem -Path (Join-Path $repoRoot 'docs') -Filter '*.md' -File).Count
            $match = [regex]::Match($readme, '\|\s*Documentation pages\s*\|\s*(?<count>\d+)\s*\|')
            $match.Success | Should -BeTrue
            $match.Groups['count'].Value | Should -Be "$expectedPages"
        }

        It 'recipe counts match docs/RECIPES.md headings' {
            $recipes = Read-RepoText 'docs/RECIPES.md'
            $expected = ([regex]::Matches($recipes, '(?m)^### ')).Count
            $expected | Should -Be 65
            (Read-RepoText 'README.md') | Should -Match "has $expected task-oriented recipes"
            (Read-RepoText 'docs/README.md') | Should -Match "$expected ready-to-run recipes"
        }
    }

    Context 'Release version carriers' {
        It 'module manifest, CHANGELOG badge/heading, docs and MCP package agree' {
            $manifest = Import-PowerShellDataFile -Path (Join-Path $repoRoot 'src/BugFreeUmbrella/BugFreeUmbrella.psd1')
            $version = [string]$manifest.ModuleVersion
            $changelog = Read-RepoText 'CHANGELOG.md'
            $changelog | Should -Match "version-$([regex]::Escape($version))-blue"
            ([regex]::Match($changelog, '(?m)^## \[(?<v>\d+\.\d+\.\d+)\]')).Groups['v'].Value | Should -Be $version
            (Read-RepoText 'docs/README.md') | Should -Match "Current release:\*\* \[v$([regex]::Escape($version))"
            (Read-RepoText 'docs/Script-Catalog.md') | Should -Match "Latest Release\*\* \| \[v$([regex]::Escape($version))"
            ((Read-RepoText 'mcp-server/package.json') | ConvertFrom-Json).version | Should -Be $version
        }

        It 'architecture header and SECURITY supported versions track the module version' {
            $manifest = Import-PowerShellDataFile -Path (Join-Path $repoRoot 'src/BugFreeUmbrella/BugFreeUmbrella.psd1')
            $version = [string]$manifest.ModuleVersion
            Read-RepoText 'docs/ARCHITECTURE.md' | Should -Match ([regex]::Escape("**Applies to:** v$version"))
            $minor = (($version -split '\.')[0..1] -join '.')
            Read-RepoText 'SECURITY.md' | Should -Match ("(?m)^\|\s*" + [regex]::Escape("$minor.x") + "\s*\|\s*:white_check_mark:")
        }

        It 'keeps audited documentation claims aligned with the tree' {
            $readme = Read-RepoText 'README.md'
            $readme | Should -Match '51 detect/remediate pairs \(103 scripts\)'
            $readme | Should -Match 'Proactive remediation pairs \| 51 \(103 scripts\)'

            $contributing = Read-RepoText 'CONTRIBUTING.md'
            $contributing | Should -Match '`fail: true`'
            $contributing | Should -Not -Match '`fail: false`'

            $warp = Read-RepoText 'WARP.md'
            $warp | Should -Match 'Invoke-Pester -Path ./Tests/CLI\.Tests\.ps1'
            $warp | Should -Not -Match 'Tests/Script\.Tests\.ps1'

            $mcpDoc = Read-RepoText 'docs/MCP-Server.md'
            $mcpDoc | Should -Match '11 integration tests'
            $mcpDoc | Should -Not -Match '9 integration tests'
            $mcpReadme = Read-RepoText 'mcp-server/README.md'
            $mcpReadme | Should -Match 'tsx src/index\.ts — no build needed; restart to reload'
            $mcpReadme | Should -Not -Match 'tsx watch'

            $securityDate = [regex]::Match((Read-RepoText 'SECURITY.md'), 'Last Updated\*\*: (?<date>\d{4}-\d{2}-\d{2})').Groups['date'].Value
            $latestReleaseDate = [regex]::Match((Read-RepoText 'CHANGELOG.md'), '(?m)^## \[\d+\.\d+\.\d+\] - (?<date>\d{4}-\d{2}-\d{2})').Groups['date'].Value
            ([datetime]$securityDate) | Should -BeGreaterOrEqual ([datetime]$latestReleaseDate)
        }

        It 'CHANGELOG Last Updated is not older than the latest release heading' {
            $changelog = Read-RepoText 'CHANGELOG.md'
            $lastUpdatedMatch = [regex]::Match($changelog, '\*\*Last Updated\*\*:\s*(?<date>\d{4}-\d{2}-\d{2})')
            $lastUpdatedMatch.Success | Should -BeTrue
            $headingMatch = [regex]::Match($changelog, '(?m)^## \[\d+\.\d+\.\d+\] - (?<date>\d{4}-\d{2}-\d{2})')
            $headingMatch.Success | Should -BeTrue
            ([datetime]$lastUpdatedMatch.Groups['date'].Value) | Should -BeGreaterOrEqual ([datetime]$headingMatch.Groups['date'].Value)
        }
    }
}
