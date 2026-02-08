Write-Host "Fetching Conditional Access policies via Microsoft Graph..."

# Ensure output folder exists
if (-not (Test-Path "..\data")) {
    New-Item -ItemType Directory -Path "..\data" | Out-Null
}

# Connect to Microsoft Graph
. .\Connect_Graph.ps1

# Query Conditional Access policies
$policies = Get-MgIdentityConditionalAccessPolicy -All

# Normalize and select important fields
$export = $policies | Select-Object `
    Id,
    DisplayName,
    State,
    CreatedDateTime,
    ModifiedDateTime,
    Conditions,
    GrantControls,
    SessionControls

# Export to JSON (audit-ready)
$export |
    ConvertTo-Json -Depth 15 |
    Out-File "..\data\current_ca_policies.json" -Encoding utf8

Write-Host "Export completed: data\current_ca_policies.json"
Write-Host "Total policies found: $($export.Count)"
