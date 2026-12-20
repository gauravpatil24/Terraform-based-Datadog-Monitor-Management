module "storage" {
  source   = "./modules/datadog-monitor"
  for_each = var.storage_monitors

  name               = each.value.name
  query              = each.value.query
  warning            = each.value.warning
  critical           = each.value.critical
  warning_recovery   = each.value.warning_recovery
  critical_recovery  = each.value.critical_recovery
  message            = each.value.message
  monitor_type       = "query alert"
  priority           = 2
  renotify_interval  = 20
  escalation_message = "Storage alert is still active. Please investigate immediately."

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "environment:lab",
    "monitor_group:storage"
  ]
}

moved {
  from = datadog_monitor.storage["disk_usage"]
  to   = module.storage["disk_usage"].datadog_monitor.this
}