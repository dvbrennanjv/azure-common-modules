variable "scope" {
  type        = string
  description = "Resource ID to assign the role at (resource, resource group or subscription)."
}

variable "role_definition_name" {
  type        = string
  description = "Built-in or custom role name, e.g. AcrPull."
}

variable "principal_id" {
  type        = string
  description = "Object ID of the user, group or managed identity."
}

variable "principal_type" {
  type        = string
  default     = "ServicePrincipal"
  description = "ServicePrincipal (includes managed identities), User or Group."

  validation {
    condition     = contains(["ServicePrincipal", "User", "Group"], var.principal_type)
    error_message = "principal_type must be ServicePrincipal, User or Group."
  }
}