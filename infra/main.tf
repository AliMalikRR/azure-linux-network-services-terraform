resource "azurerm_resource_group" "rg_hub" {
  name     = "rg-hub"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "rg_spoke1" {
  name     = "rg-spoke1"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "rg_spoke2" {
  name     = "rg-spoke2"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "rg_monitoring" {
  name     = "rg-monitoring"
  location = var.location
  tags     = local.tags
}