output "id" {
  value = azurerm_container_registry.acr.id
}

output "name" {
  value = azurerm_container_registry.acr.name
}

output "principal_id" {
  value = try(azurerm_container_registry.acr.identity[0].principal_id, null)
}

output "login_server" {
  value = azurerm_container_registry.acr.login_server
}