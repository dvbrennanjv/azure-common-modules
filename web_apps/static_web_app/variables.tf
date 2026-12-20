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
  type    = string
  default = "West US 2"
  validation {
    condition     = contains(["West US 2", "Central US", "East US 2", "West Europe", "East Asia"], var.location)
    error_message = "Static Web Apps are only available in West US 2, Central US, East US 2, West Europe and East Asia."
  }
  description = "azure resource location"
}

variable "resource_group_name" {
  type        = string
  description = "resource group name for placement"
}

# SKU
variable "sku_size" {
  type    = string
  default = "Free"
}

variable "sku_tier" {
  type    = string
  default = "Free"
  validation {
    condition     = contains(["Free", "Standard"], var.sku_tier) && var.sku_tier == var.sku_size
    error_message = "sku_tier and sku_size must both be Free or both be Standard."
  }
}

# App Settings

variable "app_settings" {
  type        = map(string)
  default     = {}
  sensitive   = true
  description = "Settings for the managed Functions API (/api) only. Not visible to the frontend; use build-time variables for that."
}

# Repos
variable "repository_branch" {
  type    = string
  default = null
}

variable "repository_url" {
  type    = string
  default = null
}

variable "repository_token" {
  type      = string
  default   = null
  sensitive = true

  validation {
    condition = (
      length(compact([var.repository_url, var.repository_branch])) == 0 && var.repository_token == null
      ) || (
      length(compact([var.repository_url, var.repository_branch])) == 2 && var.repository_token != null
    )
    error_message = "repository_url, repository_branch and repository_token must all be set or all be null."
  }
}

# Identity
variable "identity_type" {
  type        = string
  default     = null
  description = "SystemAssigned, UserAssigned, 'SystemAssigned, UserAssigned', or null for no identity."

  validation {
    condition = var.identity_type == null ? true : contains(
      ["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"],
      var.identity_type
    )
    error_message = "identity_type must be SystemAssigned, UserAssigned, \"SystemAssigned, UserAssigned\", or null."
  }

  validation {
    condition     = var.identity_type == null ? true : var.sku_tier == "Standard"
    error_message = "Managed identity requires sku_tier = \"Standard\"."
  }

}

variable "user_assigned_identity_ids" {
  type        = list(string)
  default     = []
  description = "User-assigned identity IDs. Required when identity_type includes UserAssigned."

  validation {
    condition     = strcontains(coalesce(var.identity_type, "none"), "UserAssigned") ? length(var.user_assigned_identity_ids) > 0 : true
    error_message = "user_assigned_identity_ids must have at least one ID when identity_type includes UserAssigned."
  }
}


