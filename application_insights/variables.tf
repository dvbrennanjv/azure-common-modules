variable "service" {
  type        = string
  description = "app/product used in naming"
}

variable "index3" {
  type        = string
  description = "3 numbers used for naming"
}

variable "env" {
  type        = string
  description = "env code (pr, ts, dv)"
}

variable "location" {
  type        = string
  default     = "West US"
  description = "azure resource location"
}

variable "resource_group_name" {
  type        = string
  description = "resource group name for placement"
}

variable "workspace_id" {
  type        = string
  description = "Log Analytics workspace ID. Required (classic App Insights is retired)."
}

variable "application_type" {
  type    = string
  default = "web"

  validation {
    condition     = contains(["web", "java", "MobileCenter", "Node.JS", "other", "phone", "store", "ios"], var.application_type)
    error_message = "Invalid application_type."
  }
}



