# 1. Який провайдер завантажити
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.81.0"
    }
  }

}

provider "azurerm" {
  features {}
}

module "resource_group_storage" {
  source  = "Eugene456/resource_group_storage/azurerm"
  version = "1.0.0"

  storage_account_name    = "yevhenii6789"
  resource_group_location = "East US"
}