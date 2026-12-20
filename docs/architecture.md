# Datadog Terraform Architecture

## 1. Overview

This project uses Terraform to manage Datadog monitors through Infrastructure as Code (IaC).

Instead of creating and maintaining every monitor individually through the Datadog UI, Terraform allows us to define monitor configurations in code, reuse common configurations through modules, and manage changes consistently.

The project demonstrates a practical approach to managing different types of infrastructure and storage monitors.

## 2. High-Level Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Feature Branch]
    C --> D[VS Code]
    D --> E[Terraform Configuration]

    E --> F[Reusable Datadog Monitor Module]
    F --> G[Terraform Provider]
    G --> H[Datadog API]
    H --> I[Datadog Platform]

    I --> J[Managed Datadog Monitors]

    D --> K[Terraform Plan]
    K --> L[Review Changes]
    L --> M[Terraform Apply]
    M --> G
```

## 3. Project Components

### GitHub Repository

The repository stores Terraform configuration files and project documentation.

Developers can create feature branches, modify monitor configurations, and submit pull requests for review before merging changes into the main branch.

### Terraform Configuration

The root Terraform configuration defines the monitors and passes their settings to reusable modules.

The project separates monitor configurations into different files:

| File | Responsibility |
|---|---|
| `storage-monitors.tf` | Storage-related monitors |
| `infrastructure-monitors.tf` | Infrastructure monitors such as CPU and memory |
| `environment-storage-monitors.tf` | Environment-specific storage monitors |
| `monitors.tf` | Additional monitor resources and imported monitor configuration |
| `variables.tf` | Input variable definitions |
| `provider.tf` | Datadog provider configuration |
| `versions.tf` | Terraform and provider version requirements |

### Reusable Datadog Monitor Module

The module is located at:

`modules/datadog-monitor/`

It contains the common configuration required to create Datadog monitors.

The module accepts inputs such as:

- Monitor name
- Monitor query
- Monitor type
- Warning and critical thresholds
- Recovery thresholds
- Notification message
- Priority
- Re-notification interval
- Escalation message
- Tags

Using a reusable module reduces duplicated Terraform code and makes monitor management easier.

## 4. Monitor Organisation

The project currently demonstrates three monitor groups.

### Storage Monitors

Storage monitors track disk utilisation and use configurable warning, critical and recovery thresholds.

### Infrastructure Monitors

Infrastructure monitors cover:

- CPU utilisation
- Memory utilisation

Each monitor can have its own priority, thresholds and escalation settings.

### Environment-Based Storage Monitors

Storage monitors can be configured separately for environments such as:

- Production
- Development

This allows different thresholds and alert priorities depending on the environment.

The environment-specific queries assume that the corresponding environment tags exist on the monitored Datadog metrics.

## 5. Terraform Execution Workflow

The project follows a manual Terraform execution workflow.

```mermaid
flowchart TD
    A[Update Monitor Configuration] --> B[terraform fmt]
    B --> C[terraform validate]
    C --> D[terraform plan]
    D --> E{Review Plan}
    E -->|Unexpected Changes| F[Fix Configuration]
    F --> D
    E -->|Approved| G[terraform apply]
    G --> H[Datadog Monitors Updated]
    H --> I[Verify in Datadog UI]
```

Commands used:

```powershell
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Terraform plan should always be reviewed before applying changes.

## 6. Authentication

The Terraform Datadog provider authenticates using:

- Datadog API key
- Datadog Application key

Credentials are supplied through environment variables rather than being hardcoded into Terraform configuration files.

The provider is configured to communicate with the Datadog US1 API endpoint.

## 7. State Management

Terraform state maintains the mapping between Terraform resources and Datadog monitors.

This project uses local state for lab practice.

The following files are excluded from Git:

- `terraform.tfstate`
- `terraform.tfstate.backup`
- `terraform.tfvars`

For production implementations, a secure remote state backend with appropriate access controls, locking and backup procedures should be considered.

## 8. Current Implementation Scope

The project demonstrates:

- Reusable Datadog monitor modules
- Storage and infrastructure monitoring
- Environment-specific monitor configurations
- Warning, critical and recovery thresholds
- Monitor priority and escalation settings
- Importing an existing Datadog monitor into Terraform state
- Terraform formatting, validation and plan verification
- Git-based source control workflow

This is a practice implementation. It does not represent a production deployment or a benchmark of consolidating 400+ monitors.