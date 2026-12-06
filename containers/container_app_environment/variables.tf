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

variable "public_network_access_enabled" {
  type        = bool
  default     = true
  description = "Network settings for access"
}

variable "identity_type" {
  type        = string
  default     = null
  description = "SystemAssigned, UserAssigned, 'SystemAssigned, UserAssigned', or null for no identity."

  validation {
    condition = var.identity_type == null || contains(
      ["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"],
      var.identity_type
    )
    error_message = "identity_type must be SystemAssigned, UserAssigned, or \"SystemAssigned, UserAssigned\"."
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

variable "logs_destination" {
  type        = string
  default     = "log-analytics"
  description = "log-analytics, azure-monitor, or null (logs are only streamed, not stored)."

  validation {
    condition     = var.logs_destination == null || contains(["log-analytics", "azure-monitor"], var.logs_destination)
    error_message = "logs_destination must be log-analytics, azure-monitor, or null."
  }
}

variable "log_analytics_workspace_id" {
  type        = string
  default     = null
  description = "Required when logs_destination is log-analytics."

  validation {
    condition     = var.logs_destination != "log-analytics" || var.log_analytics_workspace_id != null
    error_message = "log_analytics_workspace_id is required when logs_destination is log-analytics."
  }
}

variable "profile_name" {
  type        = string
  default     = "Consumption"
  description = "Profile name for workload profile."
}

variable "workload_profile_type" {
  type        = string
  default     = "Consumption"
  description = "Workload Profile Type"
}

variable "minimum_count" {
  type        = number
  default     = null
  description = "Minimum node count. Required for Dedicated profiles; leave null for Consumption."
}

variable "maximum_count" {
  type        = number
  default     = null
  description = "Maximum node count. Required for Dedicated profiles; leave null for Consumption."

  validation {
    condition = (
      var.workload_profile_type == "Consumption" ||
      (var.minimum_count != null && var.maximum_count != null && var.minimum_count <= var.maximum_count)
    )
    error_message = "Dedicated workload profiles need minimum_count and maximum_count set, with minimum_count <= maximum_count."
  }
}


