#Requires -Modules Pester

<#
.SYNOPSIS
    Pester contract tests for repository automation configuration.

.DESCRIPTION
    Guards the automation workflows and configuration (Dependabot grouping, PR path
    labeler, release publishing, CodeQL, dependency review and validation workflow
    concurrency/timeouts) against silent regression.

.NOTES
    File Name      : Automation.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Repository automation contracts' {
    BeforeAll {
        $repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        function Read-RepoText {
            param([string]$RelativePath)
            Get-Content -LiteralPath (Join-Path $repoRoot $RelativePath) -Raw
        }
    }

    Context 'Dependabot configuration' {
        It 'does not configure an unused NuGet ecosystem' {
            $raw = Read-RepoText '.github/dependabot.yml'
            $raw | Should -Not -Match 'package-ecosystem:\s*"nuget"'
        }

        It 'tracks GitHub Actions and npm with grouped minor/patch updates' {
            $raw = Read-RepoText '.github/dependabot.yml'
            $raw | Should -Match 'package-ecosystem:\s*"github-actions"'
            $raw | Should -Match 'package-ecosystem:\s*"npm"'
            $raw | Should -Match 'directory:\s*"/mcp-server"'
            $raw | Should -Match 'groups:'
            ([regex]::Matches($raw, 'update-types:\s*\["minor",\s*"patch"\]')).Count | Should -BeGreaterOrEqual 2
        }
    }

    Context 'Pull request labeler' {
        It 'only labels pull requests with labels present in the canonical catalog' {
            $catalog = Read-RepoText '.github/labels.json' | ConvertFrom-Json
            $labeler = Read-RepoText '.github/labeler.yml'
            $keys = [regex]::Matches($labeler, '(?m)^([a-z0-9][a-z0-9 -]*):\s*$') |
                ForEach-Object { $_.Groups[1].Value.Trim() }
            $keys.Count | Should -BeGreaterThan 0
            foreach ($key in $keys) {
                @($catalog.PSObject.Properties.Name) | Should -Contain $key
            }
        }

        It 'runs on pull_request_target with actions/labeler v7 and pull-requests write' {
            $wf = Read-RepoText '.github/workflows/pr-labeler.yml'
            $wf | Should -Match 'pull_request_target:'
            $wf | Should -Match 'pull-requests:\s*write'
            $wf | Should -Match 'actions/labeler@v7'
        }
    }

    Context 'Release automation' {
        It 'creates or updates a GitHub Release from the tag and changelog' {
            $wf = Read-RepoText '.github/workflows/release-module.yml'
            $wf | Should -Match 'contents:\s*write'
            $wf | Should -Match 'Get-ReleaseNotes\.ps1'
            $wf | Should -Match 'gh release create'
            $wf | Should -Match 'gh release upload'
            $wf | Should -Match 'gh release edit'
            $wf | Should -Match 'Compress-Archive'
            $wf | Should -Match 'RELEASE_ZIP'
        }

        It 'validates tag/version readiness and main ancestry before releasing' {
            $wf = Read-RepoText '.github/workflows/release-module.yml'
            $wf | Should -Match 'Test-ReleaseReadiness\.ps1'
            $wf | Should -Match ([regex]::Escape("if (`$tag -notmatch '^v([0-9]+\.[0-9]+\.[0-9]+)$')"))
            $wf | Should -Match 'Verify tag commit is on main'
            $wf | Should -Match 'compare/\$env:TAG_SHA\.\.\.main'
            $wf | Should -Match "'ahead', 'identical'"
            $wf | Should -Match 'RequiredVersion 1\.25\.0'
        }

        It 'keeps manual dispatch as a build and packaging rehearsal only' {
            $wf = Read-RepoText '.github/workflows/release-module.yml'
            $wf | Should -Match "if: startsWith\(github\.ref, 'refs/tags/'\)"
            $wf | Should -Match 'Publish to PSGallery'
            $wf | Should -Match 'Create or update GitHub Release'
            $wf | Should -Not -Match '\(prerelease/build suffixes trimmed'
        }

        It 'ships the release-notes and readiness helpers' {
            Test-Path -LiteralPath (Join-Path $repoRoot 'tools/Get-ReleaseNotes.ps1') | Should -BeTrue
            Test-Path -LiteralPath (Join-Path $repoRoot 'tools/Test-ReleaseReadiness.ps1') | Should -BeTrue
        }

        It 'uses a valid jq filter when checking for an existing GitHub Release' {
            $wf = Read-RepoText '.github/workflows/release-module.yml'
            $wf | Should -Match "--jq '\.\[\]\.tagName'"
            $wf | Should -Not -Match 'tagName =='
            $wf | Should -Match '\$existingTags -contains \$tag'
        }
    }

    Context 'Security workflows' {
        It 'runs CodeQL for javascript-typescript with security-events write' {
            $wf = Read-RepoText '.github/workflows/codeql.yml'
            $wf | Should -Match 'github/codeql-action/init@v4'
            $wf | Should -Match 'github/codeql-action/analyze@v4'
            $wf | Should -Match 'javascript-typescript'
            $wf | Should -Match 'security-events:\s*write'
        }

        It 'runs Dependency Review on pull requests and fails on high severity' {
            $wf = Read-RepoText '.github/workflows/dependency-review.yml'
            $wf | Should -Match 'actions/dependency-review-action@v5'
            $wf | Should -Match 'fail-on-severity:\s*high'
        }
    }

    Context 'Validation workflow efficiency' {
        It 'sets workflow concurrency and job timeouts' {
            $wf = Read-RepoText '.github/workflows/validate-powershell.yml'
            $wf | Should -Match '(?m)^concurrency:'
            $wf | Should -Match 'cancel-in-progress:'
            ([regex]::Matches($wf, 'timeout-minutes:\s*\d+')).Count | Should -BeGreaterOrEqual 5
        }

        It 'runs the full-repository PSScriptAnalyzer scan once' {
            $wf = Read-RepoText '.github/workflows/validate-powershell.yml'
            $wf | Should -Not -Match 'Enforce policy rules \(settings of record\)'
            $wf | Should -Not -Match 'Falling back to per-file analysis'
            ([regex]::Matches($wf, 'Invoke-ScriptAnalyzer @invokeArgs')).Count | Should -Be 1
        }

        It 'lints workflows with a pinned actionlint version on workflow changes' {
            $wf = Read-RepoText '.github/workflows/workflow-lint.yml'
            ([regex]::Matches($wf, "['""]\.github/workflows/\*\*['""]")).Count | Should -Be 2 -Because "push and PR triggers should scope to workflow changes"
            $wf | Should -Match 'rhysd/actionlint:1\.7\.12'
            $wf | Should -Match '-ignore SC2129'
            $wf | Should -Match 'permissions:\s*\n\s*contents:\s*read'
            $wf | Should -Match 'timeout-minutes:\s*10'
            $wf | Should -Match 'cancel-in-progress:'
            Read-RepoText '.github/workflows/README.md' | Should -Match 'workflow-lint\.yml'
        }

        It 'retries pinned module installs after transient PSGallery failures' {
            $validate = Read-RepoText '.github/workflows/validate-powershell.yml'
            $validate | Should -Match 'for \(\$attempt = 1; \$attempt -le 3; \$attempt\+\+\)'
            $validate | Should -Match 'Failed to install Pester after 3 attempts\.'
            $validate | Should -Match 'Failed to install PSScriptAnalyzer after 3 attempts\.'
            $release = Read-RepoText '.github/workflows/release-module.yml'
            $release | Should -Match 'Failed to install PSScriptAnalyzer after 3 attempts\.'
        }

        It 'runs the MCP server test suite on Node 24 after building' {
            $wf = Read-RepoText '.github/workflows/validate-powershell.yml'
            $wf | Should -Match "node-version:\s*'24'"
            $wf | Should -Match 'name: Test \(npm test\)'
            $wf | Should -Match 'run: npm test'
        }

        It 'fails the Pester gate closed when config is missing or no tests pass' {
            $wf = Read-RepoText '.github/workflows/validate-powershell.yml'
            $wf | Should -Match 'Pester config not found at \./Tests/Pester\.Config\.psd1 — failing closed'
            $wf | Should -Not -Match 'Pester config not found.*— skipping'
            $wf | Should -Match '\$result\.TotalCount -eq 0 -or \$result\.PassedCount -eq 0'
        }

        It 'declares read-only top-level permissions for the validation workflow' {
            $wf = Read-RepoText '.github/workflows/validate-powershell.yml'
            $wf | Should -Match '(?m)^permissions:\r?\n\s+contents:\s*read'
        }
    }
}
