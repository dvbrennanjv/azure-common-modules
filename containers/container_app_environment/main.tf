resource "azurerm_container_app_environment" "cae" {
  name                          = "cae-${var.service}-${var.env}${var.index3}"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  public_network_access_enabled = var.public_network_access_enabled
  logs_destination              = var.logs_destination
  log_analytics_workspace_id    = var.logs_destination == "log-analytics" ? var.log_analytics_workspace_id : null

  workload_profile {
    name                  = var.profile_name
    workload_profile_type = var.workload_profile_type
    minimum_count         = var.workload_profile_type == "Consumption" ? null : var.minimum_count
    maximum_count         = var.workload_profile_type == "Consumption" ? null : var.maximum_count
  }

  dynamic "identity" {
    for_each = var.identity_type == null ? [] : [1]
    content {
      type         = var.identity_type
      identity_ids = strcontains(var.identity_type, "UserAssigned") ? var.user_assigned_identity_ids : null
    }
  }

}