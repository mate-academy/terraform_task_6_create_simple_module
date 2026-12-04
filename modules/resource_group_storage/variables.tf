variable "resource_group_name" {
  default     = "examplegroupname"
  description = "The name of the resource group"
}

variable "storage_account_name" {
  default     = "examplestorageaccountname"
  description = "The name of the storage account"
}

variable "location" {
  description = "The location for all resources."
  default     = "East US"
}