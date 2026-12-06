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

variable daily_quota_gb {
  type        = number
  default     = -1
  description = "Max quota cost cap."
}


variable "sku" {
  type    = string
  default = "PerGB2018"
}

variable "retention_in_days" {
  type    = number
  default = 30

  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "retention_in_days must be between 30 and 730."
  }
}


variable "identity_type" {
  type        = string
  default     = null
  description = "SystemAssigned, UserAssigned, or null for no identity."

  validation {
    condition = var.identity_type == null || contains(
      ["SystemAssigned", "UserAssigned"],
      var.identity_type
    )
    error_message = "identity_type must be SystemAssigned, UserAssigned."
  }
}

variable "user_assigned_identity_ids" {
  type        = list(string)
  default     = []
  description = "Required when identity_type includes UserAssigned."

  validation {
    condition = (
      var.identity_type == null ||
      !strcontains(coalesce(var.identity_type, ""), "UserAssigned") ||
      length(var.user_assigned_identity_ids) > 0
    )
    error_message = "user_assigned_identity_ids must have at least one ID when identity_type includes UserAssigned."
  }
}



