variable "name" {
  description = "Name of the Datadog monitor"
  type        = string
}

variable "query" {
  description = "Datadog monitor query"
  type        = string
}

variable "warning" {
  description = "Warning threshold"
  type        = number
  default     = null
}

variable "critical" {
  description = "Critical threshold"
  type        = number
  default     = null
}

variable "warning_recovery" {
  description = "Warning recovery threshold"
  type        = number
  default     = null
}

variable "critical_recovery" {
  description = "Critical recovery threshold"
  type        = number
  default     = null
}

variable "message" {
  description = "Notification message for the monitor"
  type        = string
}

variable "tags" {
  description = "Tags assigned to the Datadog monitor"
  type        = list(string)
  default     = []
}


variable "monitor_type" {
  description = "Type of Datadog monitor"
  type        = string
  default     = "query alert"
}


variable "priority" {
  description = "Monitor priority from 1 (highest) to 5 (lowest)"
  type        = number
  default     = 3
}

variable "renotify_interval" {
  description = "Minutes before sending another notification"
  type        = number
  default     = null
}

variable "escalation_message" {
  description = "Message sent during monitor escalation"
  type        = string
  default     = null
}