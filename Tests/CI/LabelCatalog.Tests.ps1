#Requires -Modules Pester

<#
.SYNOPSIS
    Contract tests for the canonical label catalog and every workflow/template that names labels.

.DESCRIPTION
    Guards .github/labels.json against malformed entries and verifies that labels
    referenced by issue templates, stale settings, the issue-labeler workflow and
    label-based tooling all exist in the catalog. Also confirms the two label
    scripts load the shared catalog rather than carrying duplicated lists.

.NOTES
    File Name      : LabelCatalog.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Label catalog and references' {
    BeforeAll {
        $repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        function Read-RepoText {
            param([string]$RelativePath)
            Get-Content -LiteralPath (Join-Path $repoRoot $RelativePath) -Raw
        }
        $script:catalog = Read-RepoText '.github/labels.json' | ConvertFrom-Json
        $script:catalogNames = @($script:catalog.PSObject.Properties.Name)
    }

    Context 'Canonical catalog' {
        It 'has unique well-formed entries with color and description' {
            $script:catalogNames.Count | Should -BeGreaterThan 40
            $script:catalogNames | ForEach-Object {
                $entry = $script:catalog.$_
                $_.Trim() | Should -Be $_
                $_ | Should -Not -BeNullOrEmpty
                $entry.color | Should -Match '^[0-9A-Fa-f]{6}$'
                $entry.description | Should -Not -BeNullOrEmpty
            }
        }

        It 'includes labels required by issue templates and repository automation' {
            foreach ($required in @('bug', 'enhancement', 'new-script', 'triage', 'security', 'stale', 'dependencies')) {
                $script:catalogNames | Should -Contain $required
            }
        }
    }

    Context 'Issue templates' {
        It 'only use labels from the canonical catalog' {
            $templates = @(Get-ChildItem -Path (Join-Path $repoRoot '.github/ISSUE_TEMPLATE') -Filter '*.yml' -File)
            $templates.Count | Should -BeGreaterThan 0
            foreach ($template in $templates) {
                $raw = Get-Content -LiteralPath $template.FullName -Raw
                foreach ($match in [regex]::Matches($raw, '(?m)^labels:\s*\[([^\]]*)\]')) {
                    $names = @($match.Groups[1].Value -split ',' | ForEach-Object { $_.Trim().Trim('"').Trim("'") } | Where-Object { $_ })
                    foreach ($name in $names) {
                        $script:catalogNames | Should -Contain $name -Because "$($template.Name) references label '$name'"
                    }
                }
            }
        }
    }

    Context 'Stale workflow' {
        It 'references only labels present in the catalog' {
            $raw = Read-RepoText '.github/workflows/stale.yml'
            $matches = [regex]::Matches($raw, "(?m)^\s*(?:stale-(?:issue|pr)-label|exempt-(?:issue|pr)-labels):\s*'([^']+)'")
            $matches.Count | Should -BeGreaterOrEqual 4
            foreach ($match in $matches) {
                foreach ($name in @($match.Groups[1].Value -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })) {
                    $script:catalogNames | Should -Contain $name -Because "stale.yml references label '$name'"
                }
            }
            $script:catalogNames | Should -Contain 'stale'
        }
    }

    Context 'Issue labeler and label scripts' {
        It 'only pushes labels present in the catalog' {
            $raw = Read-RepoText '.github/workflows/issue-labeler.yml'
            $pushed = @([regex]::Matches($raw, "labels\.push\('([^']+)'\)") | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)
            $pushed.Count | Should -BeGreaterThan 20
            foreach ($name in $pushed) {
                $script:catalogNames | Should -Contain $name -Because "issue-labeler can push label '$name'"
            }
            $colorBlock = [regex]::Match($raw, 'const labelColors = \{(?s:(.*?))\};')
            $colorBlock.Success | Should -BeTrue
            $colorNames = @([regex]::Matches($colorBlock.Groups[1].Value, "'([^']+)':\s*'[0-9A-Fa-f]{6}'") | ForEach-Object { $_.Groups[1].Value })
            $colorNames.Count | Should -BeGreaterThan 20
            foreach ($name in $colorNames) {
                $script:catalogNames | Should -Contain $name -Because "issue-labeler color map references '$name'"
            }
        }

        It 'loads labels.json in both label management scripts' {
            $create = Read-RepoText '.github/scripts/create-labels.ps1'
            $create | Should -Match 'labels\.json'
            $create | Should -Match 'ConvertFrom-Json'
            $create | Should -Not -Match '\$labels\s*=\s*@\(\s*@\{'
            $sync = Read-RepoText 'tools/Sync-Labels.ps1'
            $sync | Should -Match 'labels\.json'
            $sync | Should -Match 'ConvertFrom-Json'
        }
    }
}
