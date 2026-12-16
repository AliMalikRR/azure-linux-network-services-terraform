resource "azurerm_resource_group" "rg_hub" {
  name     = "hub-rg"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "rg_spoke1" {
  name     = "spoke1-rg"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "rg_spoke2" {
  name     = "spoke2-rg"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "rg_monitoring" {
  name     = "monitoring-rg"
  location = var.location
  tags     = local.tags
}