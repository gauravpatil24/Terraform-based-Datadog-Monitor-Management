# Datadog Monitor Consolidation Using Terraform

## 1. Business Problem

In large monitoring environments, teams may maintain hundreds of Datadog monitors.

When monitors are created individually, several challenges can arise:

- Repeated Terraform resource definitions.
- Difficulty maintaining consistent thresholds.
- More effort required when updating monitor configurations.
- Increased chances of configuration differences.
- Difficulties managing monitors across multiple environments.

For this project, we use a client scenario involving more than 400 monitors. The objective is to demonstrate how Terraform modules and reusable configurations can simplify monitor management.

**Note:** This lab demonstrates the consolidation approach; it does not migrate or benchmark an actual production environment containing 400+ monitors.

## 2. Traditional Approach

Consider managing three storage monitors individually.

```hcl
resource "datadog_monitor" "disk_server_1" {
  name  = "Disk Usage - Server 1"
  type  = "query alert"
  query = "avg(last_5m):avg:system.disk.in_use{host:server-1} > 0.90"

  message = "Disk usage is high on Server 1."
}

resource "datadog_monitor" "disk_server_2" {
  name  = "Disk Usage - Server 2"
  type  = "query alert"
  query = "avg(last_5m):avg:system.disk.in_use{host:server-2} > 0.90"

  message = "Disk usage is high on Server 2."
}

resource "datadog_monitor" "disk_server_3" {
  name  = "Disk Usage - Server 3"
  type  = "query alert"
  query = "avg(last_5m):avg:system.disk.in_use{host:server-3} > 0.90"

  message = "Disk usage is high on Server 3."
}
```

Each monitor requires a separate resource definition, even though the overall configuration is very similar.

## 3. Consolidation Using Terraform

We can use a reusable module and Terraform `for_each` to manage multiple monitors through a single module block.

### Step 1: Define monitor configurations

In `terraform.tfvars`, define the monitor-specific values:

```hcl
storage_monitors = {
  server_1 = {
    name    = "Disk Usage - Server 1"
    query   = "avg(last_5m):avg:system.disk.in_use{host:server-1} > 0.90"
    warning = 0.85
    critical = 0.90
    message = "Disk usage is high on Server 1."
  }

  server_2 = {
    name    = "Disk Usage - Server 2"
    query   = "avg(last_5m):avg:system.disk.in_use{host:server-2} > 0.90"
    warning = 0.85
    critical = 0.90
    message = "Disk usage is high on Server 2."
  }

  server_3 = {
    name    = "Disk Usage - Server 3"
    query   = "avg(last_5m):avg:system.disk.in_use{host:server-3} > 0.90"
    warning = 0.85
    critical = 0.90
    message = "Disk usage is high on Server 3."
  }
}
```

### Step 2: Use a reusable module

In `storage-monitors.tf`:

```hcl
module "storage" {
  source   = "./modules/datadog-monitor"
  for_each = var.storage_monitors

  name    = each.value.name
  query   = each.value.query
  message = each.value.message

  warning  = each.value.warning
  critical = each.value.critical

  monitor_type = "query alert"

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "monitor_group:storage"
  ]
}
```

The module creates one Datadog monitor for each entry in the input map.

The common resource implementation remains inside `modules/datadog-monitor/main.tf`.

## 4. How for_each Works

Terraform evaluates the input map and creates a separate module instance for every key.

```mermaid
flowchart TD
    A[storage_monitors variable] --> B[for_each]
    B --> C[server_1]
    B --> D[server_2]
    B --> E[server_3]

    C --> F[Reusable Monitor Module]
    D --> F
    E --> F

    F --> G[Datadog Monitor 1]
    F --> H[Datadog Monitor 2]
    F --> I[Datadog Monitor 3]
```

Terraform addresses the resulting resources using their map