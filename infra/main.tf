// RG
resource "azurerm_resource_group" "rg_networking" {
  name     = "networking-rg"
  location = var.main_region
}

// RG
resource "azurerm_resource_group" "rg_compute" {
  name     = "compute-rg"
  location = var.main_region
}