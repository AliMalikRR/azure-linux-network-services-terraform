locals {
  tags = {
    project     = "linux-network-services"
    environment = var.location
    managed_by  = "terraform"
  }
}