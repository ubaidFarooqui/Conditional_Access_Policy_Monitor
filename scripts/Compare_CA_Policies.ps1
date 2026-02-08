Write-Host "Comparing Conditional Access policies against baseline..."

$baselinePath = "..\data\baseline_ca_policies.json"
$currentPath  = "..\data\current_ca_policies.json"

$baseline = Get-Content $baselinePath | ConvertFrom-Json
$current  = Get-Content $currentPath  | ConvertFrom-Json

$report = @()

# Policies removed or changed
foreach ($base in $baseline) {
    $curr = $current | Where-Object { $_.Id -eq $base.Id }

    if (-not $curr) {
        $report += [PSCustomObject]@{
            PolicyName = $base.DisplayName
            ChangeType = "Policy removed"
            Severity   = "High"
        }
    }
    elseif ($base.State -ne $curr.State) {
        $report += [PSCustomObject]@{
            PolicyName = $base.DisplayName
            ChangeType = "Policy state changed"
            Severity   = "Medium"
        }
    }
}

# Policies newly added
foreach ($curr in $current) {
    if (-not ($baseline | Where-Object { $_.Id -eq $curr.Id })) {
        $report += [PSCustomObject]@{
            PolicyName = $curr.DisplayName
            ChangeType = "New policy added"
            Severity   = "Medium"
        }
    }
}

if ($report.Count -eq 0) {
    Write-Host "No drift detected."
}
else {
    $report | Export-Csv "..\output\drift_report.csv" -NoTypeInformation
    Write-Host "Drift detected. Report saved to output\drift_report.csv"
}

