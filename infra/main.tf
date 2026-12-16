resource "azurerm_resource_group" "hub" {
  name     = "rg-${local.name_prefix}-hub"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "spoke1" {
  name     = "rg-${local.name_prefix}-spoke1"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "spoke2" {
  name     = "rg-${local.name_prefix}-spoke2"
  location = var.location
  tags     = local.tags
}

resource "azurerm_resource_group" "monitoring" {
  name     = "rg-${local.name_prefix}-monitoring"
  location = var.location
  tags     = local.tags
}