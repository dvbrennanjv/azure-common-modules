resource "azurerm_resource_group" "rg" {
  name     = "rg-$(var.service)-$(var.env)$(var.index3)"
  location = var.location
}
