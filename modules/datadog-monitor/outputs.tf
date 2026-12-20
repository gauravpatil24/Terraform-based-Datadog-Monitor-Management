output "monitor_id" {
  description = "ID of the created Datadog monitor"
  value       = datadog_monitor.this.id
}

output "monitor_name" {
  description = "Name of the created Datadog monitor"
  value       = datadog_monitor.this.name
}