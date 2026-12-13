<#
.SYNOPSIS
    Identifies unattached Azure Managed Disks and unassociated Public IPs for FinOps cleanup.
#>
param(
    [Parameter(Mandatory = $false)]
    [string]$OutputCsvPath = ".\idle-azure-resources.csv"
)

$ErrorActionPreference = "Stop"

Write-Host "Scanning for unattached Managed Disks..."
$unattachedDisks = az disk list --query "[?managedBy==null].{Type:'ManagedDisk', Name:name, ResourceGroup:resourceGroup, Location:location, SizeGB:diskSizeGb, Sku:sku.name}" -o json | ConvertFrom-Json

Write-Host "Scanning for unassociated Public IPs..."
$orphanPips = az network public-ip list --query "[?ipConfiguration==null].{Type:'PublicIP', Name:name, ResourceGroup:resourceGroup, Location:location, SizeGB:0, Sku:sku.name}" -o json | ConvertFrom-Json

$report = @()
$report += $unattachedDisks
$report += $orphanPips

if ($report.Count -eq 0) {
    Write-Host "[OK] No idle disks or orphaned Public IPs found."
} else {
    $report | Export-Csv -Path $OutputCsvPath -NoTypeInformation
    Write-Host "[FINOPS] Exported $($report.Count) idle resource(s) to $OutputCsvPath"
}
