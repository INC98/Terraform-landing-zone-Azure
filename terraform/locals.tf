locals {

  normalized_project_name = lower(var.project_name)
  resource_prefix = "${local.normalized_project_name}-${var.environment}"
  storage_account_name = lower(
    replace(
      "${local.normalized_project_name}${var.environment}storage001",
      "-",
      ""
    )
  )
}