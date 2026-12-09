module "rgp" {
  source = "./modules/rgp"
  name = "${local.resource_prefix}-rg"
  location = var.location
}

module "network" {
  source = "./modules/network"
  resource_group_name = module.rgp.name
  location = var.location
  vnet_name = "${local.resource_prefix}-vnet"
  subnets = var.subnets
}

module keyvault {
  source = "./modules/keyvault"
  name = "${local.resource_prefix}-kv"
  location = var.location
  resource_group_name = module.rgp.name
}

module "identity" {

  source = "./modules/midentity"
  name = "${local.resource_prefix}-identity"
  location = var.location
  resource_group_name = module.rgp.name

}

module "role_assignment" {

  source = "./modules/roles"
  scope = module.rgp.id
  role_definition_name = "Reader"
  principal_id = module.identity.principal_id

}

module "storage" {

  for_each = var.storage_accounts
  source = "./modules/storage"
  name = lower(
    replace(
      "${local.normalized_project_name}${var.environment}${each.value.suffix}001",
      "-",
      ""
    )
  )

  location = var.location
  resource_group_name = module.rgp.name
  storage_config = var.storage_config

}

module "storage_container" {

  source = "./modules/storage-container"
  name = "app-data"
  storage_account_id = module.storage["app"].id

}

module "storage_role_assignment" {

  source = "./modules/roles"
  scope = module.storage["app"].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id = module.identity.principal_id

}