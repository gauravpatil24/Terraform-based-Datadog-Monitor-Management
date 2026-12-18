resource "datadog_monitor" "storage" {
  for_each = var.storage_monitors

  name = each.value.name
  type = "query alert"

  query   = each.value.query
  message = each.value.message

  monitor_thresholds {
    warning  = each.value.warning
    critical = each.value.critical
  }

  include_tags        = true
  require_full_window = false
  notify_no_data      = false

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "environment:lab",
    "monitor_group:storage"
  ]
}