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

variable "resource_group_name" {
  type        = string
  description = "resource group name for placement"
}

variable "termination_grace_period_seconds" {
  type        = number
  description = "The time in seconds after the container is sent the termination signal before the process if forcibly killed"
}

variable "revision_mode" {
  type        = string
  default     = "Single"
  description = "Revision mode of the container app."
}

variable "container_app_environment_id" {
  type        = string
  description = "Resource ID of the Container App Environment."
}

variable "workload_profile_name" {
  type        = string
  default     = "Consumption"
  description = "Workload profile to run on. Must match a profile in the environment."
}

variable "container_name" {
  type        = string
  default     = null
  description = "Name of the Container. Defaults to var.service."
}

variable "container_image" {
  type        = string
  nullable    = false
  description = "Initial container image. Later image changes are ignored so the pipeline owns deployments."
}

variable "container_cpu" {
  type        = number
  default     = 0.25
  description = "CPU count for the container app."
}

variable "container_memory" {
  type        = string
  default     = "0.5Gi"
  description = "Memory count for the container app."
}

# --- Identity / registry ---

variable "identity_type" {
  type        = string
  default     = "UserAssigned"
  description = "SystemAssigned, UserAssigned, 'SystemAssigned, UserAssigned', or null for no identity."

  validation {
    condition = var.identity_type == null ? true : contains(
      ["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"],
      var.identity_type
    )
    error_message = "identity_type must be SystemAssigned, UserAssigned, \"SystemAssigned, UserAssigned\", or null."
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

variable "registry_server" {
  type        = string
  default     = null
  description = "Registry login server, e.g. crmyappdv001.azurecr.io. Null for a public image."
}

variable "registry_identity_id" {
  type        = string
  default     = null
  description = "User-assigned identity ID used to pull from the registry (needs AcrPull), or \"System\"."

  validation {
    condition = var.registry_server == null ? true : (
      var.registry_identity_id == null ? false : (
        var.registry_identity_id == "System" || contains(var.user_assigned_identity_ids, var.registry_identity_id)
      )
    )
    error_message = "When registry_server is set, registry_identity_id must be \"System\" or one of user_assigned_identity_ids."
  }
}

# --- Secrets / environment variables ---

variable "secrets" {
  type        = map(string)
  default     = {}
  sensitive   = true
  description = "Secrets as { secret-name = value }. Names: lowercase letters, numbers and '-'."
}

variable "env_vars" {
  type        = map(string)
  default     = {}
  description = "Plain environment variables, e.g. { ASPNETCORE_ENVIRONMENT = \"Production\" }."
}

variable "secret_env_vars" {
  type        = map(string)
  default     = {}
  description = "Environment variables read from a secret: { ENV_VAR_NAME = \"secret-name\" }."
}

# --- Ingress ---

variable "ingress_external_enabled" {
  type        = bool
  default     = true
  description = "Allow traffic from outside the Container App Environment."
}

variable "ingress_target_port" {
  type        = number
  default     = 8080
  description = "Port the container listens on. Also used by the health probes."
}

variable "ingress_transport" {
  type        = string
  default     = "auto"
  description = "auto, http, http2 or tcp. WebSockets work with auto or http."

  validation {
    condition     = contains(["auto", "http", "http2", "tcp"], var.ingress_transport)
    error_message = "ingress_transport must be auto, http, http2 or tcp."
  }
}

# --- Scale ---

variable "min_replicas" {
  type        = number
  default     = 1
  description = "Minimum replicas. 1 keeps the app warm; 0 scales to zero (cold start on first request)."
}

variable "max_replicas" {
  type        = number
  default     = 1
  description = "Maximum replicas. Keep at 1 for apps that hold state in memory (e.g. SignalR without a backplane)."

  validation {
    condition     = var.max_replicas >= 1 && var.min_replicas >= 0 && var.min_replicas <= var.max_replicas
    error_message = "Need max_replicas >= 1 and 0 <= min_replicas <= max_replicas."
  }
}

# --- Health probes ---

variable "liveness_probe_path" {
  type        = string
  default     = "/healthz"
  description = "HTTP path for the liveness probe on ingress_target_port. Null to disable."
}

variable "readiness_probe_path" {
  type        = string
  default     = "/ready"
  description = "HTTP path for the readiness probe on ingress_target_port. Null to disable."
}
