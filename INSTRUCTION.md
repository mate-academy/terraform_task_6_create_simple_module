
Module that creates an Azure Resource Group and a Storage Account.

## Usage

Use the module from the Terraform Registry:

```hcl
provider "azurerm" {
  features {}
}

module "resource_group_storage" {
  source  = "Nicotqq/rg-storage-creation/azurerm//modules/resource_group_storage"
  version = "1.0.0"

  resource_group_name  = "rg-demo"
  storage_account_name = "nicotqqstorage12345"
}
```

Then run:

```bash
terraform init
terraform apply
```

Authenticate to Azure first (for example with `az login`). Recent versions of the `azurerm` provider also need a subscription ID, set either in the `provider` block or in the `ARM_SUBSCRIPTION_ID` environment variable.

## Variables

| Name | Description | Default |
|------|-------------|---------|
| `resource_group_name` | The name of the resource group | `example_groupe_name` |
| `storage_account_name` | The name of the storage account (3-24 characters, lowercase letters and digits only, globally unique) | `examplestorageaccount` |
| `location` | The location for all resources | `East US` |

## Outputs

- `resource_group_id` - the ID of the created resource group
- `storage_account_id` - the ID of the created storage account