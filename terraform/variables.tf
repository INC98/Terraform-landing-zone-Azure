variable "project_name" {
  type = string
}

variable "environment" {
  type = string
  validation {
    condition = contains(
      ["dev", "prod"],
      var.environment
    )
    error_message = "environment debe ser dev o prod."
  }
}

variable "location" {
  type = string
}

variable "storage_config" {

  type = object({
    account_tier = string
    account_replication_type = string
  })

}

variable "subnets" {
  type = map(string)
} 

variable "storage_accounts" {

  type = map(object({
    suffix = string
  }))

}