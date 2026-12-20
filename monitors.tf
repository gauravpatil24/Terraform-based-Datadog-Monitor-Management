

resource "datadog_monitor" "disk_usage_forecast_lab" {
  name = "Terraform Lab - Disk Usage Forecast"
  type = "query alert"

  query = <<EOT
max(next_3d):forecast((1 - avg:system.disk.free{*} by {host,device} / avg:system.disk.total{*} by {host,device}) * 100, "seasonal", 1, interval="60m", seasonality="weekly") >= 99
EOT

  message = <<EOT
Disk utilization is forecast to reach a critical level
within the next three days.

Please investigate the affected host and device.

Managed using Terraform.
EOT

  tags = [
    "managed_by:terraform",
    "environment:lab",
    "project:datadog-monitoring"
  ]

  draft_status        = "published"
  include_tags        = false
  require_full_window = false

  monitor_thresholds {
    critical          = 99
    critical_recovery = 89
  }
}


resource "datadog_monitor" "manual_cpu_import" {
  name    = "Manual - CPU Import Practice"
  type    = "query alert"
  query   = "avg(last_5m):avg:system.cpu.user{*} by {host} > 80"
  message = "CPU usage is high on host {{host.name}}: {{value}}% (threshold {{threshold}}%)."

  include_tags        = true
  require_full_window = true
  notify_no_data      = false
  new_group_delay     = 300

  monitor_thresholds {
    warning  = 70
    critical = 80
  }

  tags = []
}