terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.105.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "resource_group_storage" {
  source = "git::https://github.com/DmytroPoshyvak/terraform-azurerm-resource_group_storage.git?ref=v1.0.0"

  resource_group_name  = "dmposh-rg"
  storage_account_name = "dmposhstorage2026"
  location             = "East US"
}