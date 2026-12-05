variable service {
  type        = string
  description = "app/product used in naming"
}

variable index3 {
  type        = string
  description = "3 numbers used for naming"
}

variable env {
  type        = string
  description = "env code (pr, ts, dv)"
}

variable location {
  type        = string
  default     = "West US"
  description = "azure resource location"
}

variable resource_group {
  type        = string
  description = "resource group name for placement"
}


variable tier {
  type        = string
  default     = "Standard"
  description = "Account tier for Storage Account"
}

variable replication_type {
  type        = string
  default     = "LRS"
  description = "Account replication type"
}

variable account_kind {
  type        = string
  default     = "StorageV2"
  description = "Defines the kind of account"
}

variable public_access {
  type        = string
  default     = "Enabled"
  description = "Network settings for access"
}

