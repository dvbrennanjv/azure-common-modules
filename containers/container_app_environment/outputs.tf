output "id" {
  value = azurerm_container_app_environment.cae.id
}

output "name" {
  value = azurerm_container_app_environment.cae.name
}

output "principal_id" {
  value = try(azurerm_container_app_environment.cae.identity[0].principal_id, null)
}