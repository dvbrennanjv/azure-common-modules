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
  type        = bool
  default     = false
  description = "Network settings for access"
}

variable allow_nested_items_to_be_public {
  type        = bool
  default     = false
  description = "nested items can be read without signing in"
}

variable shared_access_key_enabled {
  type        = bool
  default     = false
  description = "shared keys enabled"
}

variable min_tls_version {
  type        = string
  default     = "TLS1_2"
  description = "minimumn TLS version"
}



