#Requires -Modules Pester

<#
.SYNOPSIS
    Validates Get-BUCatalog's filesystem fallback when metadata.json is absent.

.DESCRIPTION
    Ensures the fallback mirrors the generated catalog: script paths are relative
    to scripts/ (no double scripts/ prefix) and deprecated forwarding shim trees
    are excluded just like tools/Build-Catalog.ps1 and the MCP server.

.NOTES
    File Name  : CatalogFallback.Tests.ps1
    Prerequisite: PowerShell 7.0+, Pester 5.7.1
#>

Describe "Get-BUCatalog filesystem fallback" -Tag 'CLI' {

    BeforeAll {
        $script:RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
        $script:CatalogFunction = Join-Path $script:RepoRoot 'src/BugFreeUmbrella/Public/Get-BUScript.ps1'
    }

    It "excludes deprecated shim trees and returns catalog-relative paths when metadata.json is missing" {
        $fixture = Join-Path ([System.IO.Path]::GetTempPath()) ("bu-catalog-" + [guid]::NewGuid().ToString('N'))
        try {
            $publicDir = Join-Path $fixture 'Public'
            $keepDir = Join-Path $fixture 'scripts/utilities'
            $wingetDir = Join-Path $fixture 'scripts/endpoints/devices/winget'
            $proactiveDir = Join-Path $fixture 'scripts/endpoints/devices/proactive-remediations'
            New-Item -ItemType Directory -Path $publicDir, $keepDir, $wingetDir, $proactiveDir -Force | Out-Null
            Copy-Item -LiteralPath $script:CatalogFunction -Destination (Join-Path $publicDir 'Get-BUScript.ps1')
            Set-Content -LiteralPath (Join-Path $keepDir 'Keep-Me.ps1') -Value '# keep' -Encoding utf8
            Set-Content -LiteralPath (Join-Path $wingetDir 'Shim-Winget.ps1') -Value '# shim' -Encoding utf8
            Set-Content -LiteralPath (Join-Path $proactiveDir 'Shim-Proactive.ps1') -Value '# shim' -Encoding utf8

            $observed = & {
                . (Join-Path $publicDir 'Get-BUScript.ps1')
                $catalog = Get-BUCatalog
                [pscustomobject]@{
                    Count = @($catalog.scripts).Count
                    Paths = @($catalog.scripts.path)
                    Categories = @($catalog.scripts.category)
                    TotalScripts = $catalog.totalScripts
                }
            }

            $observed.Count | Should -Be 1 -Because "only the non-deprecated script should be cataloged in the fallback"
            $observed.TotalScripts | Should -Be 1
            $observed.Paths | Should -Contain 'utilities/Keep-Me.ps1' -Because "fallback paths must match metadata.json's scripts-relative convention"
            $observed.Paths | Should -Not -Contain 'scripts/utilities/Keep-Me.ps1'
            $observed.Categories | Should -Contain 'utilities'
        }
        finally {
            Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
