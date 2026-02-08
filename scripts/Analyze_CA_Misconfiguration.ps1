Write-Host "Analyzing Conditional Access policy misconfigurations..."

$path = "..\data\current_ca_policies.json"

$policies = Get-Content $path | ConvertFrom-Json

$findings = @()

foreach ($policy in $policies) {

    # 1. Policy exists but is not enforced
    if ($policy.State -ne "enabled") {
        $findings += [PSCustomObject]@{
            PolicyName = $policy.DisplayName
            Issue      = "Policy not enforced"
            Risk       = "High"
        }
    }

    # 2. MFA not required in grant controls
    if (-not ($policy.GrantControls.BuiltInControls -contains "mfa")) {
        $findings += [PSCustomObject]@{
            PolicyName = $policy.DisplayName
            Issue      = "MFA not enforced"
            Risk       = "High"
        }
    }

    # 3. Excluded users or groups (risk indicator)
    if ($policy.Conditions.Users.ExcludeUsers.Count -gt 0) {
        $findings += [PSCustomObject]@{
            PolicyName = $policy.DisplayName
            Issue      = "Excluded users present"
            Risk       = "Medium"
        }
    }
}

if ($findings.Count -eq 0) {
    Write-Host "No misconfigurations detected."
}
else {
    $findings | Export-Csv "..\output\misconfiguration_report.csv" -NoTypeInformation
    Write-Host "Misconfigurations detected. Report saved to output\misconfiguration_report.csv"
}

