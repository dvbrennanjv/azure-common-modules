output "id" {
  value = azurerm_static_web_app_custom_domain.static_web_app_custom_domain.id
}

output "validation_token" {
  value     = azurerm_static_web_app_custom_domain.static_web_app_custom_domain.validation_token
  sensitive = true
}
