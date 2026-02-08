$TenantId = $env:GRAPH_TENANT_ID
$ClientId = $env:GRAPH_CLIENT_ID
$Secret   = $env:GRAPH_CLIENT_SECRET

if (-not $TenantId -or -not $ClientId -or -not $Secret) {
    throw "Graph environment variables are not set."
}

$SecureSecret = ConvertTo-SecureString $Secret -AsPlainText -Force
$Credential   = New-Object System.Management.Automation.PSCredential($ClientId, $SecureSecret)

Connect-MgGraph `
    -TenantId $TenantId `
    -ClientSecretCredential $Credential `
    -NoWelcome
