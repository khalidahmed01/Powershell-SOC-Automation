#connect to Azure account
Connect-AzAccount

#get list of active subscription
Get-AzSubscription

#set correct subscripton
Set-AzContext -Subscription  "Azure subscription 1"

#get all active incidents from Sentinel
Get-AzSentinelIncident -ResourceGroupName "sentinel" -WorkspaceName "SentinelWS" |
Where-Object {$_.Status -eq "New" -or $_.Status -eq "Active"}|
Select-Object Title, CreatedTimeUtc, ProviderIncidentId, ProviderName, OwnerAssignedTo, Severity, Status , Url, AdditionalDataTactic, RelatedAnalyticRuleId| 
Sort-Object Severity |
Format-Table 