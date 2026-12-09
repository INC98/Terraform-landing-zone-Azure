resource "azurerm_storage_account" "this" {

  name = var.name
  resource_group_name = var.resource_group_name
  location = var.location
  account_tier = var.storage_config.account_tier
  account_replication_type = var.storage_config.account_replication_type

}