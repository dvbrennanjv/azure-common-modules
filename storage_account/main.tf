resource "azurerm_storage_account" "storage" {
    name                            = "st${var.service}${var.env}${var.index3}"
    resource_group_name             = var.resource_group
    location                        = var.location
    account_kind                    = var.account_kind
    account_tier                    = var.tier
    account_replication_type        = var.replication_type
    public_network_access_enabled   = var.public_access
}