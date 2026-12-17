resource "azurerm_public_ip" "router" {
  name                = "pip-router"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg_hub.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.tags
}

resource "azurerm_network_interface" "router" {
  name                  = "nic-router"
  location              = var.location
  resource_group_name   = azurerm_resource_group.rg_hub.name
  ip_forwarding_enabled = true
  tags                  = local.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.hub_nva.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.1.4"
    public_ip_address_id          = azurerm_public_ip.router.id
  }
}

resource "azurerm_linux_virtual_machine" "router" {
  name                            = "vm-router"
  location                        = var.location
  resource_group_name             = azurerm_resource_group.rg_hub.name
  size                            = "Standard_F1as_v7"
  admin_username                  = var.admin_username
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.router.id]
  tags                            = local.tags

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  custom_data = filebase64("${path.module}/cloud-init-router.yaml")

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}