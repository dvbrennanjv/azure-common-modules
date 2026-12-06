resource "azurerm_log_analytics_workspace" "log" {
  name                = "log-${var.service}-${var.env}${var.index3}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  retention_in_days   = var.retention_in_days
  daily_quota_gb      = var.daily_quota_gb

  dynamic "identity" {
    for_each = var.identity_type == null ? [] : [1]
    content {
      type         = var.identity_type
      identity_ids = strcontains(var.identity_type, "UserAssigned") ? var.user_assigned_identity_ids : null
    }
  }

}