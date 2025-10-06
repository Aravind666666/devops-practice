terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  required_version = ">= 1.0"
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "flask-demo-rg"
  location = "westeurope"
}

resource "azurerm_service_plan" "plan" {
  name                = "flask-demo-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  kind                = "Linux"
  reserved            = true
  sku_name            = "B1"
  os_type             = "Linux"
}

resource "azurerm_web_app" "webapp" {
  name                = "flask-demo-$(random_string.suffix.result)"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    linux_fx_version = "PYTHON|3.9"
  }
}

resource "random_string" "suffix" {
  length  = 4
  upper   = false
  special = false
}
