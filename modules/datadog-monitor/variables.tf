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