resource "azurerm_static_web_app" "static_web_app" {
  name                = "stapp-${var.service}-${var.env}${var.index3}"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_tier            = var.sku_tier
  sku_size            = var.sku_size
  repository_branch   = var.repository_branch
  repository_url      = var.repository_url
  repository_token    = var.repository_token
  app_settings        = var.app_settings

  dynamic "identity" {
    for_each = var.identity_type == null ? [] : [1]
    content {
      type         = var.identity_type
      identity_ids = strcontains(var.identity_type, "UserAssigned") ? var.user_assigned_identity_ids : null
    }
  }

}