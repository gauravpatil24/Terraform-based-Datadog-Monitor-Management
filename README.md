# Terraform-Based Datadog Monitor Management

A practical Infrastructure as Code (IaC) project demonstrating how to create, manage, consolidate and import Datadog monitors using Terraform.

The project focuses on reusable Terraform modules, monitor consolidation, environment-based monitoring, alert thresholds, re-notification and escalation settings, and importing existing Datadog monitors into Terraform state.

## 1. Project Overview

In large monitoring environments, maintaining hundreds of individually configured Datadog monitors can become difficult.

Common challenges include:

- Duplicate monitor configurations.
- Inconsistent warning and critical thresholds.
- Difficulties maintaining monitors across environments.
- Repetitive manual configuration.
- Lack of standardisation.
- Difficulty bringing existing monitors under Infrastructure as Code management.

This project demonstrates how Terraform can address these challenges through reusable modules, dynamic resource creation and structured monitor configurations.

## 2. Project Objectives

- Manage Datadog monitors using Terraform.
- Create reusable Terraform modules.
- Consolidate similar monitoring configurations.
- Implement environment-based monitoring.
- Configure warning, critical and recovery thresholds.
- Configure monitor priorities and re-notification policies.
- Import existing Datadog monitors into Terraform.
- Maintain infrastructure changes through Git and GitHub.

## 3. Architecture

```text
                 Terraform Configuration
                          |
                          |
                    Root Module
                          |
          +---------------+---------------+
          |               |               |
     Infrastructure    Storage       Environment
       Monitors        Monitors       Monitoring
          |               |               |
          +---------------+---------------+
                          |
                   Reusable Module
                  datadog-monitor
                          |
                 Terraform Provider
                          |
                    Datadog API
                          |
                 Datadog Monitoring
                          |
          +---------------+---------------+
          |               |               |
         CPU            Memory           Disk
       Monitoring      Monitoring      Monitoring
```

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| Datadog | Monitoring and alert management |
| HCL | Terraform configuration language |
| VS Code | Development environment |
| PowerShell | Local Terraform execution |
| Git | Version control |
| GitHub | Source code management and collaboration |

## 5. Project Structure

```text
Terraform-based-Datadog-Monitor-Management/
│
├── docs/
│   ├── architecture.md
│   ├── monitor-consolidation.md
│   └── monitor-import.md
│
├── modules/
│   └── datadog-monitor/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── versions.tf
│
├── environment-storage-monitors.tf
├── infrastructure-monitors.tf
├── storage-monitors.tf
├── monitors.tf
│
├── provider.tf
├── versions.tf
├── variables.tf
├── outputs.tf
│
├── terraform.tfvars.example
├── .gitignore
└── README.md
```

## 6. Implemented Monitoring Capabilities

### Infrastructure Monitoring

Implemented CPU and memory monitoring using a reusable Terraform module.

### Storage Monitoring

Implemented disk utilisation monitoring with:

- Warning thresholds.
- Critical thresholds.
- Recovery thresholds.
- Host and device grouping.

### Environment-Based Monitoring

Implemented separate production and development disk monitors using Datadog environment tags.

Example:

```hcl
avg(last_5m):avg:system.disk.in_use{env:production} by {host,device} > 0.95
```

```hcl
avg(last_5m):avg:system.disk.in_use{env:development} by {host,device} > 0.90
```

### Alert Configuration

The reusable module supports:

- Monitor priority.
- Warning and critical thresholds.
- Warning and critical recovery thresholds.
- Re-notification intervals.
- Escalation messages.
- Monitor tags.

## 7. Reusable Terraform Module

The project uses a reusable module located at:

`modules/datadog-monitor/`

The module accepts configuration through variables instead of requiring separate resource definitions for every monitor.

Example:

```hcl
module "infrastructure" {
  source   = "./modules/datadog-monitor"
  for_each = var.infrastructure_monitors

  name              = each.value.name
  query             = each.value.query
  warning           = each.value.warning
  critical          = each.value.critical
  warning_recovery  = each.value.warning_recovery
  critical_recovery = each.value.critical_recovery
  message           = each.value.message
  monitor_type      = "query alert"

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "environment:lab",
    "monitor_group:infrastructure"
  ]
}
```

## 8. Importing Existing Datadog Monitors

An important part of this project is adopting an existing Datadog monitor into Terraform without creating a duplicate.

The following workflow was practised:

1. Create an existing monitor through the Datadog UI.
2. Retrieve its monitor ID.
3. Write the corresponding Terraform resource configuration.
4. Import the existing monitor into Terraform state.
5. Reconcile configuration differences.
6. Verify the final Terraform plan.

Example:

```powershell
terraform import datadog_monitor.manual_cpu_import 356281746
```

Importing an existing monitor brings it under Terraform state management without recreating it.

## 9. Terraform Execution Workflow

The project uses a manual Terraform execution workflow.

```text
Developer
    |
    v
Git Feature Branch
    |
    v
Modify Terraform Configuration
    |
    v
terraform fmt
    |
    v
terraform validate
    |
    v
terraform plan
    |
    v
Review Proposed Changes
    |
    v
terraform apply
    |
    v
Datadog Monitor Updated
    |
    v
Git Commit and Push
    |
    v
Pull Request and Merge
```

Commands:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Terraform plan is reviewed before applying infrastructure changes.

## 10. Datadog Authentication

The Datadog Terraform provider uses an API key and application key.

Set the credentials as environment variables in PowerShell:

```powershell
$secure = Read-Host "Enter Datadog API Key" -AsSecureString
$env:DD_API_KEY = [System.Net.NetworkCredential]::new("", $secure).Password

$secure = Read-Host "Enter Datadog Application Key" -AsSecureString
$env:DD_APP_KEY = [System.Net.NetworkCredential]::new("", $secure).Password
```

Credentials are not stored in the Git repository.

## 11. Security Considerations

The following files must not be committed:

- `terraform.tfstate`
- `terraform.tfstate.backup`
- `terraform.tfvars`
- API keys and application keys.
- Other sensitive configuration files.

The project uses `.gitignore` to exclude sensitive Terraform files.

**Production consideration:** A production implementation should use a secure remote Terraform backend with appropriate access controls, state locking and backup policies.

## 12. Validation and Testing

The project has been tested through local Terraform execution.

Validation includes:

- Terraform formatting.
- Terraform configuration validation.
- Terraform plan review.
- Datadog monitor creation.
- Monitor import.
- Terraform state verification.
- Configuration drift reconciliation.

Final verification:

```text
No changes. Your infrastructure matches the configuration.
```

## 13. Future Improvements

Potential enhancements include:

- Additional Datadog monitor types.
- Terraform remote state management.
- Automated Terraform validation through GitHub Actions.
- More advanced monitor consolidation.
- Standardised alert templates.
- Integration with Slack and PagerDuty.
- Automated monitor inventory and reporting.

## 14. Learning Outcomes

This project provides practical experience with:

- Terraform modules.
- Terraform `for_each`.
- Terraform variables and outputs.
- Datadog monitor resources.
- Monitor grouping.
- Threshold and recovery configuration.
- Alert prioritisation.
- Terraform import.
- Configuration drift reconciliation.
- Git branching and pull requests.

## 15. Disclaimer

This is a practical learning and demonstration project.

The configurations are designed to demonstrate Terraform-based Datadog monitor management. Actual production deployment requires validation against the organisation's Datadog metrics, tags, notification integrations and monitoring requirements.