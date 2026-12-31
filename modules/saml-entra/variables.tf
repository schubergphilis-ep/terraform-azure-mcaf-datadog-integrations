variable "owners" {
  type = set(string)
}

variable "datadog_url" {
  description = "The Datadog organization name"
  type        = string
}

variable "datadog_tenant_name" {
  description = ""
  type = string
}

variable "saml_notification_email_addresses" {
  type        = list(string)
  description = "List of email addresses to receive SAML certificate expiry notifications."
}

variable "saml_assigned_groups" {
  type = map(object({
    role = string
  }))
  description = "List of Azure Entra ID group display names to assign to the Enterprise Application"
  default     = {}
}