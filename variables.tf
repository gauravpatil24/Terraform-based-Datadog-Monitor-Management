
variable "storage_monitors" {
  description = "Configuration for storage monitoring alerts"

  type = map(object({
    name      = string
    query     = string
    warning   = number
    critical  = number
    message   = string
  }))
}
