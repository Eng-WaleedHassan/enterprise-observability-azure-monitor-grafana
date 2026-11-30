<#
.SYNOPSIS
    Queries Log Analytics Heartbeat telemetry to compute 30-day availability % and downtime minutes.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string]$WorkspaceId,
    [double]$TargetSloPct = 99.95,
    [string]$OutputCsv = ".\monthly-slo-report-$(Get-Date -Format 'yyyyMM').csv"
)

$ErrorActionPreference = 'Stop'
$kql = @"
Heartbeat
| where TimeGenerated > ago(30d)
| summarize ActiveMinutes = dcount(bin(TimeGenerated, 1m)) by Computer
| extend TotalMinutes = 43200.0
| extend AvailabilityPct = round((ActiveMinutes / TotalMinutes) * 100.0, 3)
| extend DowntimeMinutes = toint(TotalMinutes - ActiveMinutes)
| order by AvailabilityPct asc
"@

$res = Invoke-AzOperationalInsightsQuery -WorkspaceId $WorkspaceId -Query $kql
$rows = $res.Results | ForEach-Object {
    [PSCustomObject]@{
        Computer        = $_.Computer
        AvailabilityPct = [double]$_.AvailabilityPct
        DowntimeMinutes = [int]$_.DowntimeMinutes
        SloMet          = ([double]$_.AvailabilityPct -ge $TargetSloPct)
    }
}
$rows | Export-Csv -Path $OutputCsv -NoTypeInformation -Encoding UTF8
$rows | Format-Table -AutoSize
