// RG
resource "azurerm_resource_group" "rg_networking" {
  name     = var.rg_test_name
  location = var.main_region
}

// RG
resource "azurerm_resource_group" "rg_compute" {
  name     = "RG-Compute"
  location = var.main_region
}