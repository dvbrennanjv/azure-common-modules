output "id" {
  value = azurerm_application_insights.appi.id
}

output "connection_string" {
  value     = azurerm_application_insights.appi.connection_string
  sensitive = true
}

output "name" {
  value = azurerm_application_insights.appi.ca.name
}