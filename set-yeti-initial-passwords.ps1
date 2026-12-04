<#
.SYNOPSIS
Resets the initial password for all 30 YETI workshop accounts.

.DESCRIPTION
Prompts locally for one temporary workshop password, resets yeti01 through yeti30,
and forces a password change at the next sign-in. The password is never written to
this script, the console output, a file, or GitHub.

Run in VS Code PowerShell:
  .\set-yeti-initial-passwords.ps1 -WhatIf  # preview only
  .\set-yeti-initial-passwords.ps1          # perform the reset
#>

[CmdletBinding()]
param(
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
$SubscriptionId = '220f1d9c-c9fc-4c70-b50b-28b90b27cb7a'

if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
    throw 'Azure CLI is required. Install it first: https://aka.ms/installazurecliwindows'
}

az account set --subscription $SubscriptionId
$context = az account show --output json | ConvertFrom-Json
if ($context.id -ne $SubscriptionId) {
    throw "The active subscription is not the YETI workshop subscription."
}

Write-Host 'Sign in with an authorized YETI administrator account if prompted.' -ForegroundColor Cyan
az account get-access-token --resource https://graph.microsoft.com/ --output none

$securePassword = Read-Host 'Enter one temporary password for all 30 workshop accounts' -AsSecureString
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)

try {
    $plainPassword = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr)

    if ($plainPassword.Length -lt 14) {
        throw 'Use a temporary password with at least 14 characters.'
    }

    $confirmation = Read-Host 'This will reset yeti01 through yeti30. Type RESET-YETI to continue'
    if ($confirmation -ne 'RESET-YETI') {
        Write-Host 'Cancelled. No passwords were changed.' -ForegroundColor Yellow
        return
    }

    $body = @{
        passwordProfile = @{
            password = $plainPassword
            forceChangePasswordNextSignIn = $true
            forceChangePasswordNextSignInWithMfa = $false
        }
    } | ConvertTo-Json -Compress

    foreach ($number in 1..30) {
        $userName = 'yeti{0:D2}@nvibes.de' -f $number

        if ($WhatIf) {
            Write-Host "WhatIf: would reset $userName"
            continue
        }

        az rest `
            --method patch `
            --url "https://graph.microsoft.com/v1.0/users/$userName" `
            --body $body `
            --output none

        if ($LASTEXITCODE -ne 0) {
            throw "Password reset failed for $userName. Stop and investigate before retrying."
        }

        Write-Host "Reset: $userName" -ForegroundColor Green
    }

    if ($WhatIf) {
        Write-Host 'Preview completed. No passwords were changed.' -ForegroundColor Yellow
    }
    else {
        Write-Host 'Completed: all 30 accounts require a password change at first sign-in.' -ForegroundColor Green
    }
}
finally {
    if ($bstr -ne [IntPtr]::Zero) {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
    }
    Remove-Variable plainPassword, body, securePassword -ErrorAction SilentlyContinue
}
