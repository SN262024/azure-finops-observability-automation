<#
.SYNOPSIS
    Configures daily automated VM shutdown schedules for non-production FinOps cost savings.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroup,

    [Parameter(Mandatory = $false)]
    [string]$ShutdownTime = "2000",

    [Parameter(Mandatory = $false)]
    [string]$TimeZone = "India Standard Time"
)

$ErrorActionPreference = "Stop"

$vms = az vm list -g $ResourceGroup --query "[].name" -o json | ConvertFrom-Json
foreach ($vmName in $vms) {
    Write-Host "Applying auto-shutdown schedule ($ShutdownTime $TimeZone) to VM: $vmName"
    az vm auto-shutdown -g $ResourceGroup -n $vmName --time $ShutdownTime --timezone $TimeZone | Out-Null
}

Write-Host "[FINOPS] Auto-shutdown configured for $($vms.Count) VM(s) in $ResourceGroup."
