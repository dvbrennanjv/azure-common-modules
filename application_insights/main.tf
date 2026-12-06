resource "azurerm_application_insights" "appi" {
  name                = "appi-${var.service}-${var.env}${var.index3}"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = var.workspace_id
  application_type    = var.application_type
}