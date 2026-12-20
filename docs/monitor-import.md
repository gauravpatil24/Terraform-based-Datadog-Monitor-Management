# Import Existing Datadog Monitors into Terraform

## 1. Introduction

In an existing monitoring environment, Datadog monitors may already have been created manually through the Datadog UI.

When introducing Terraform into such an environment, recreating these monitors is not the right approach because it can result in duplicate monitors.

Terraform provides an import mechanism that allows existing Datadog monitors to be brought under Terraform management.

This document explains the import process demonstrated in this project.

## 2. Import Scenario

For this lab, we created a CPU monitor manually through the Datadog UI.

The monitor details were:

| Property | Value |
|---|---|
| Monitor name | Manual - CPU Import Practice |
| Monitor ID | `356281746` |
| Monitor type | Query Alert |
| Warning threshold | 70 |
| Critical threshold | 80 |
| Management | Terraform |

The objective was to bring this existing monitor under Terraform management without creating another monitor.

## 3. Step 1: Identify the Existing Monitor

Create or identify the monitor in the Datadog UI.

Retrieve its monitor ID from the monitor details or the Datadog API.

The monitor ID is required for Terraform import.

## 4. Step 2: Define the Terraform Resource

Before importing, define a corresponding Terraform resource in `monitors.tf`.

Example:

```hcl
resource "datadog_monitor" "manual_cpu_import" {
  name    = "Manual - CPU Import Practice"
  type    = "query alert"
  query   = "avg(last_5m):avg:system.cpu.user{*} by {host} > 80"
  message = "CPU usage is high on host {{host.name}}: {{value}}% (threshold {{threshold}}%)."

  include_tags        = true
  require_full_window = true
  new_group_delay     = 300
  notify_no_data