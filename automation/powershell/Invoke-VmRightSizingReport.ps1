<#
.SYNOPSIS
    Audits Azure VM CPU utilization via Azure Monitor Metrics to flag right-sizing candidates.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroup,

    [Parameter(Mandatory = $false)]
    [double]$CpuThresholdPercent = 15.0
)

$ErrorActionPreference = "Stop"

$vms = az vm list -g $ResourceGroup --query "[].{Id:id, Name:name, Size:hardwareProfile.vmSize}" -o json | ConvertFrom-Json

foreach ($vm in $vms) {
    $metrics = az monitor metrics list `
        --resource $vm.Id `
        --metric "Percentage CPU" `
        --interval PT1H `
        --aggregation Average `
        --query "value[0].timeseries[0].data[].average" -o json | ConvertFrom-Json

    if ($metrics -and $metrics.Count -gt 0) {
        $avgCpu = [math]::Round(($metrics | Measure-Object -Average).Average, 2)
        $status = if ($avgCpu -lt $CpuThresholdPercent) { "CANDIDATE_FOR_DOWNSIZE" } else { "HEALTHY_UTILIZATION" }
        Write-Host ("{0} | Size: {1} | Avg CPU: {2}% | Status: {3}" -f $vm.Name, $vm.Size, $avgCpu, $status)
    }
}
