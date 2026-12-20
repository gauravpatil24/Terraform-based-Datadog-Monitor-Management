variable "storage_monitors" {
  description = "Configuration for storage monitoring alerts"

  type = map(object({
    name              = string
    query             = string
    warning           = number
    critical          = number
    warning_recovery  = optional(number)
    critical_recovery = optional(number)
    message           = string
  }))
}


variable "infrastructure_monitors" {
  description = "Configuration for infrastructure monitoring"

  type = map(object({
    name               = string
    query              = string
    warning            = number
    critical           = number
    warning_recovery   = optional(number)
    critical_recovery  = optional(number)
    message            = string
    priority           = optional(number, 3)
    renotify_interval  = optional(number)
    escalation_message = optional(string)
  }))
}

variable "environment_storage_monitors" {
  description = "Storage monitoring configuration by environment"

  type = map(object({
    name               = string
    query              = string
    warning            = number
    critical           = number
    warning_recovery   = optional(number)
    critical_recovery  = optional(number)
    message            = string
    priority           = optional(number, 3)
    renotify_interval  = optional(number)
    escalation_message = optional(string)
  }))
}