module "environment_storage" {
  source   = "./modules/datadog-monitor"
  for_each = var.environment_storage_monitors

  name              = each.value.name
  query             = each.value.query
  warning           = each.value.warning
  critical          = each.value.critical
  warning_recovery  = each.value.warning_recovery
  critical_recovery = each.value.critical_recovery
  message           = each.value.message
  monitor_type      = "query alert"

  priority           = each.value.priority
  renotify_interval  = each.value.renotify_interval
  escalation_message = each.value.escalation_message

  tags = [
    "managed_by:terraform",
    "project:datadog-monitoring",
    "monitor_group:storage",
    "environment:${each.key}"
  ]
}