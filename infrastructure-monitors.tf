module "infrastructure" {
  source   = "./modules/datadog-monitor"
  for_each = var.infrastructure_monitors

  name               = each.value.name
  query              = each.value.query
  warning            = each.value.warning
  critical           = each.value.critical
  warning_recovery   = each.value.warning_recovery
  critical_recovery  = each.value.critical_recovery
  message            = each.value.message
  monitor_type       = "query alert"
  priority           = each.value.priority
  renotify_interval  = each.value.renotify_interval
  escalation_message = each.value.escalation_message

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "environment:lab",
    "monitor_group:infrastructure"
  ]
}

moved {
  from = datadog_monitor.cpu_utilization
  to   = module.infrastructure["cpu"].datadog_monitor.this
}