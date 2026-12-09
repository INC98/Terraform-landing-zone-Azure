variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "storage_config" {

  type = object({
    account_tier = string
    account_replication_type = string
  })

}