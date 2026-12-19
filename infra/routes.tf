resource "azurerm_route_table" "spoke1" {
  name                = "rt-spoke1"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg_spoke1.name
  tags                = local.tags

  route {
    name                   = "default-via-router"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = azurerm_network_interface.router.private_ip_address
  }
}

resource "azurerm_subnet_route_table_association" "spoke1_workload" {
  subnet_id      = azurerm_subnet.spoke1_workload.id
  route_table_id = azurerm_route_table.spoke1.id
}

resource "azurerm_route_table" "spoke2" {
  name                = "rt-spoke2"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg_spoke2.name
  tags                = local.tags

  route {
    name                   = "default-via-router"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = azurerm_network_interface.router.private_ip_address
  }
}

resource "azurerm_subnet_route_table_association" "spoke2_workload" {
  subnet_id      = azurerm_subnet.spoke2_workload.id
  route_table_id = azurerm_route_table.spoke2.id
}