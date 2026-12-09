resource "azurerm_key_vault" "this" {
  name = var.name
  location = var.location
  resource_group_name = var.resource_group_name
  tenant_id = "00000000-0000-0000-0000-000000000002"
  sku_name = "standard"
}