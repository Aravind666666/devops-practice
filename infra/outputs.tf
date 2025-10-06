output "web_app_url" {
  value = azurerm_web_app.webapp.default_site_hostname
}
