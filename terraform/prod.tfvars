project_name = "landing-zone"

environment = "prod"

location = "eastus"

subnets = {
  app        = "10.0.1.0/24"
  data       = "10.0.2.0/24"
  management = "10.0.3.0/24"
}

storage_accounts = {
  app = {
    suffix = "app"
  }
  logs = {
    suffix = "logs"
  }
  backup = {
    suffix = "backup"
  }
}