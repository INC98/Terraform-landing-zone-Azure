data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "landing_zone" {

  name = module.rgp.name

}