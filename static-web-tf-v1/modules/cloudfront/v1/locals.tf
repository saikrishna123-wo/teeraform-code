locals {
  default_root_object = "index.html"
  error_page = "error.html"

    default_tags = {
    Account     = contains(["dev", "uat", "prd"], var.environment) ? "Production" : "Development"
    CostCenter  = var.cost
    Project     = var.project_name
    TF-Repo     = "web-service"
    Domain      = var.fqdn
    Terraform   = "true"
    Environment = var.environment
    CreatedBy   = var.created_by
    CreatedOn   = var.created_on
  }
}