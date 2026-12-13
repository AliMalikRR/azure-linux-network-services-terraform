terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-Monitoring-Prod"
    storage_account_name = "sttfstateamalik001"
    container_name       = "tfstate-2"
    key                  = "tfstate-2"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}