resource "azurerm_user_assigned_identity" "uami" {
  location            = var.location
  name                = "id-${var.service}-${var.env}${var.index3}"
  resource_group_name = var.resource_group_name
}
