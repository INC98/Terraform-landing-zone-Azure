project_name = "landing-zone"

environment = "dev"

location = "eastus"

storage_config = {
  account_tier = "Standard"
  account_replication_type = "LRS"
}

subnets = {
  app = "10.0.1.0/24"
}

storage_accounts = {

  app = {
    suffix = "app"
  }

}