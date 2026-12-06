output "id" {
  value = azurerm_container_app.ca.id
}

output "name" {
  value = azurerm_container_app.ca.name
}

output "fqdn" {
  description = "Stable app hostname (ingress FQDN). Use this for DNS and clients."
  value       = azurerm_container_app.ca.ingress[0].fqdn
}

output "url" {
  description = "HTTPS URL of the app."
  value       = "https://${azurerm_container_app.ca.ingress[0].fqdn}"
}

output "latest_revision_fqdn" {
  description = "Hostname of the latest revision only. Changes on every new revision."
  value       = azurerm_container_app.ca.latest_revision_fqdn
}

output "custom_domain_verification_id" {
  description = "Value for the asuid TXT record when binding a custom domain."
  value       = azurerm_container_app.ca.custom_domain_verification_id
  sensitive   = true
}

output "outbound_ip_addresses" {
  value = azurerm_container_app.ca.outbound_ip_addresses
}
