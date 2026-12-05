resource "azurerm_storage_account" "storage" {
    name                      = "st${var.service}${var.env}${var.index3}"
    location                  = var.location
    account_kind              = var.account_kind
    account_tier              = var.tier
    account_replication_type  = var.replication_type
    public__network_access    = var.public_access
}