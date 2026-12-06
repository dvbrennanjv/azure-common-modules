output "id" {
  value = azurerm_storage_account.storage.id
}

output "name" {
  value = azurerm_storage_account.storage.name
}

output "principal_id" {
  value = try(azurerm_container_registry.acr.identity[0].principal_id, null)
}