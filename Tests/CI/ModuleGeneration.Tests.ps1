#Requires -Modules Pester

<#
.SYNOPSIS
    Regression tests for generated module wrapper parameter metadata and binding.

.DESCRIPTION
    Guards two module-generation faults: nested function parameters leaking into
    catalog entries for scripts with an empty top-level param block, and wrappers
    dropping all named parameters when a script takes both a username and a
    password. Also checks shorthand [Parameter(Mandatory)] detection.

.NOTES
    File Name      : ModuleGeneration.Tests.ps1
    Author         : Carme99
    Prerequisite   : Pester 5.7.1, PowerShell 7.0+
    Version        : 1.0.0
    Date           : 2026-12-15
#>

Describe 'Generated module wrappers' {
    BeforeAll {
        $repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
        $metadata = Get-Content -LiteralPath (Join-Path $repoRoot 'scripts/.catalog/metadata.json') -Raw | ConvertFrom-Json
        function Get-CatalogEntry {
            param([string]$Path)
            $metadata.scripts | Where-Object { $_.path -eq $Path } | Select-Object -First 1
        }
        Import-Module (Join-Path $repoRoot 'src/BugFreeUmbrella/BugFreeUmbrella.psd1') -Force
    }

    Context 'Catalog parameter extraction' {
        It 'does not scrape nested function parameters when the script param block is empty' {
            $entry = Get-CatalogEntry 'collaboration/microsoft365/office-apps/Update-M365Apps.ps1'
            @($entry.parameters).Count | Should -Be 0
        }

        It 'does not scrape nested function parameters from remediation scripts' {
            $entry = Get-CatalogEntry 'endpoints/remediation/system/Invoke-RemediationFixCredentialManager.ps1'
            @($entry.parameters).Count | Should -Be 0
        }

        It 'detects shorthand [Parameter(Mandatory)] attributes' {
            $entry = Get-CatalogEntry 'data/databases/Get-MySQLHealth.ps1'
            $server = $entry.parameters | Where-Object { $_.name -eq 'Server' }
            $username = $entry.parameters | Where-Object { $_.name -eq 'Username' }
            $server.mandatory | Should -BeTrue
            $username.mandatory | Should -BeTrue
        }
    }

    Context 'Wrapper parameter mirroring' {
        It 'keeps named parameters when a script takes a username and password' {
            $command = Get-Command Get-MySQLHealth -ErrorAction Stop
            foreach ($name in @('Server', 'Username', 'Password', 'Port', 'CheckReplication', 'ExportHTML')) {
                $command.Parameters.Keys | Should -Contain $name
            }
        }

        It 'does not expose phantom nested-function parameters on wrappers' {
            $command = Get-Command Update-M365AppsOfficeApps -ErrorAction Stop
            $command.Parameters.Keys | Should -Not -Contain 'ArgumentList'
            $command.Parameters.Keys | Should -Not -Contain 'Message'
            $command.Parameters.Keys | Should -Not -Contain 'Color'
        }

        It 'rejects a typed wrapper parameter value that does not convert' {
            { Get-MySQLHealth -Server 'localhost' -Username 'root' -Password 'x' -Port 'not-an-int' -WhatIf } | Should -Throw
        }

        It 'allows -WhatIf on a previously phantom-mandatory wrapper' {
            { $null = Update-M365AppsOfficeApps -WhatIf } | Should -Not -Throw
        }
    }
}
