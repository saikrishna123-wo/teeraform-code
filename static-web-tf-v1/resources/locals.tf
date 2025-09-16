locals {
  region = var.region

  allow_ecr = lookup({
    dev = 1
    uat = 1
    prd = 1
  }, var.environment, 0)

  domain      = "roadrunner-web-service"
  shortdomain = "webservices"

  account_id = data.aws_caller_identity.current.account_id

  # Define the subdomain based on the environment
  environment_subdomain = {
    dev = "dev"
    uat = "uat"
    prd = ""
  }

  domain_root     = var.domain_name
  subdomain_label = lookup(local.environment_subdomain, var.environment, "")
  fqdn            = local.subdomain_label == "" ? local.domain_root : "${local.subdomain_label}.${local.domain_root}"

  # Default tags for AWS resources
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
