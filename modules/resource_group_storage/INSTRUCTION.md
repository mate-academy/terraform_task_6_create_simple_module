# Azure Resource Group and Storage Account Module

Creates an Azure resource group and a storage account (Standard, LRS) inside it.

## Usage

```hcl
provider "azurerm" {
  features {}
}

module "resource_group_storage" {
  source  = "DmytroPoshyvak/resource_group_storage/azurerm"
  version = "1.0.0"

  resource_group_name  = "my-resource-group"
  storage_account_name = "mystorage12345"
  location             = "East US"
}
```

## Inputs

| Name | Description | Default |
|---|---|---|
| resource_group_name | Resource group name | example-resources |
| storage_account_name | Globally unique, 3-24 lowercase letters and numbers | examplestorageaccount |
| location | Azure region | East US |

## Outputs

| Name | Description |
|---|---|
| resource_group_id | ID of the resource group |
| storage_account_id | ID of the storage account |

## Run

```bash
az login
terraform init
terraform plan
terraform apply
```