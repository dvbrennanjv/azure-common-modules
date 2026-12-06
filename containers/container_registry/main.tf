locals {
  clean_service = replace(var.service,"-","")
}


resource "azurerm_container_registry" "acr" {
  name                          = "cr${local.clean_service}${var.env}${var.index3}"
  resource_group_name           = var.resource_group_name
  location                      = var.location
  sku                           = var.sku
  public_network_access_enabled = var.public_network_access_enabled

  dynamic "identity" {
    for_each = var.identity_type == null ? [] : [1]
    content {
      type         = var.identity_type
      identity_ids = strcontains(var.identity_type, "UserAssigned") ? var.user_assigned_identity_ids : null
    }
  }

}