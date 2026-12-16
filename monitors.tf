resource "datadog_monitor" "cpu_utilization" {
  name    = "Terraform - CPU Utilization Alert"
  type    = "query alert"
  message = <<-EOT
    CPU utilization has exceeded the configured threshold.

    Please investigate the affected host.

    Created and managed using Terraform.
  EOT

  query = "avg(last_5m):avg:system.cpu.user{*} by {host} > 80"
  monitor_thresholds {
    warning  = 70
    critical = 80
  }
  include_tags        = true
  require_full_window = false
  notify_no_data      = false

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "environment:lab"
  ]
}