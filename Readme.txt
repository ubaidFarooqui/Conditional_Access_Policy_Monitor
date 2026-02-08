Conditional Access Policy Export & Monitoring:

(Microsoft Entra ID · Microsoft Graph · PowerShell)

📌 Project Overview

This project implements a Conditional Access (CA) governance and monitoring solution using Microsoft Graph API and PowerShell.
The goal is to provide audit-ready visibility, configuration drift detection, and misconfiguration analysis for Conditional Access policies in a Microsoft Entra ID tenant.
This project is designed to reflect real enterprise security operations, focusing on policy consistency, enforcement gaps, and change detection.

Key Objectives:

Query Conditional Access policies using Microsoft Graph API
Export CA policies in JSON format for audit and compliance purposes
Establish a baseline configuration for governance
Detect configuration drift between baseline and current tenant state
Identify misconfigurations and enforcement gaps (e.g., disabled policies, missing MFA)

Authentication & Security:

Uses Microsoft Graph PowerShell SDK
Authenticates via Application (Client Credential) flow
Secrets are stored securely using environment variables
No credentials are hardcoded in scripts

Export Conditional Access Policies:

Script: Export_CA_Policies.ps1

Connects to Microsoft Graph
Queries all Conditional Access policies
Exports policies to current_ca_policies.json
This file serves as audit evidence and a source for further analysis.

Baseline Creation:

A baseline snapshot is created by copying:
current_ca_policies.json → baseline_ca_policies.json
The baseline represents an approved security configuration
Used for drift detection and governance

Drift Detection:

Script: Compare_CA_Policies.ps1

Detects:

Removed policies
Newly added policies
Policy enforcement state changes

Outputs:

drift_report.csv

This enables:

Change tracking
Governance validation
Audit readiness

Misconfiguration & Enforcement Gap Analysis:

Script: Analyze_CA_Misconfigurations.ps1

Checks for:

Disabled Conditional Access policies
Policies not enforcing MFA
Policies with user exclusions

Outputs:

misconfiguration_report.csv

This highlights security risks and enforcement gaps.

Skills Demonstrated

Microsoft Entra ID security architecture
Microsoft Graph API (Conditional Access)
PowerShell automation
Identity governance & compliance
Configuration drift detection
Security misconfiguration analysis