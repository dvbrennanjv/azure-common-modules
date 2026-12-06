resource "azurerm_container_app" "ca" {
  name                         = "ca-${var.service}-${var.env}${var.index3}"
  container_app_environment_id = var.container_app_environment_id
  resource_group_name          = var.resource_group_name
  revision_mode                = var.revision_mode
  workload_profile_name        = var.workload_profile_name


  template {
    termination_grace_period_seconds = var.termination_grace_period_seconds
  }


  dynamic "identity" {
    for_each = var.identity_type == null ? [] : [1]
    content {
      type         = var.identity_type
      identity_ids = strcontains(var.identity_type, "UserAssigned") ? var.user_assigned_identity_ids : null
    }
  }

  dynamic "registry" {
    for_each = var.registry_server == null ? [] : [1]
    content {
      server   = var.registry_server
      identity = var.registry_identity_id
    }
  }

  dynamic "secret" {
    for_each = nonsensitive(toset(keys(var.secrets)))
    content {
      name  = secret.value
      value = var.secrets[secret.value]
    }
  }

  ingress {
    external_enabled           = var.ingress_external_enabled
    target_port                = var.ingress_target_port
    transport                  = var.ingress_transport
    allow_insecure_connections = false

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  template {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas

    container {
      name   = coalesce(var.container_name, var.service)
      image  = var.container_image
      cpu    = var.container_cpu
      memory = var.container_memory

      dynamic "env" {
        for_each = var.env_vars
        content {
          name  = env.key
          value = env.value
        }
      }

      dynamic "env" {
        for_each = var.secret_env_vars
        content {
          name        = env.key
          secret_name = env.value
        }
      }

      dynamic "liveness_probe" {
        for_each = var.liveness_probe_path == null ? [] : [1]
        content {
          transport = "HTTP"
          port      = var.ingress_target_port
          path      = var.liveness_probe_path
        }
      }

      dynamic "readiness_probe" {
        for_each = var.readiness_probe_path == null ? [] : [1]
        content {
          transport = "HTTP"
          port      = var.ingress_target_port
          path      = var.readiness_probe_path
        }
      }
    }
  }

  lifecycle {
    ignore_changes = [template[0].container[0].image]
  }
}
