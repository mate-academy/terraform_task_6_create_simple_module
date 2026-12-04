module "terraform-azurerm-rg-storage-creation" {
  source  = "app.terraform.io/cloud-rat-ua/terraform-azurerm-rg-storage-creation/azure"
  version = "1.0.0"

  resource_group_name  = "rg-demo"
  storage_account_name = "nicotqqstorage12345"
  location             = "East US"
}
