output "resource_group_name" {
    value = module.rgp.name
}

output "vnet_name" {
    value = module.network.vnet_name
}

output "current_tenant_id" {
  value = data.azurerm_client_config.current.tenant_id
}

output "current_resource_group_name" {
  value = data.azurerm_resource_group.landing_zone.name
}