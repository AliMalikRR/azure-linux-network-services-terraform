locals {
  name_prefix = "lnxnet-${var.location}"

  tags = {
    project     = "linux-network-services"
    environment = var.location
    managed_by  = "terraform"
  }
}