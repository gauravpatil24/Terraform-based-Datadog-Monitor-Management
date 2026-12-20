resource "datadog_monitor" "this" {
  name    = var.name
  type    = "query alert"
  query   = var.query
  message = var.message

  monitor_thresholds {
    warning           = var.warning
    critical          = var.critical
    warning_recovery  = var.warning_recovery
    critical_recovery = var.critical_recovery
  }

  include_tags        = true
  require_full_window = false
  notify_no_data      = false

  tags = var.tags
}