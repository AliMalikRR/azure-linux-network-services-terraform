// RG
resource "azurerm_resource_group" "rg_networking" {
  name     = var.rg_test_name
  location = var.main_region
}