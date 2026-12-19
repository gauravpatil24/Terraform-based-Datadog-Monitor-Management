module "storage" {
  source   = "./modules/datadog-monitor"
  for_each = var.storage_monitors

  name     = each.value.name
  query    = each.value.query
  warning  = each.value.warning
  critical = each.value.critical
  message  = each.value.message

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