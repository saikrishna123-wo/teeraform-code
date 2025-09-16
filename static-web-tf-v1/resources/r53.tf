module "r53" {
  source      = "../modules/r53/v1"
  domain_name = var.domain_name
  cloudfront_distribution_domain_name = module.cloudfront.cf_domain_name
  cloudfront_distribution_hosted_zone_id = module.cloudfront.cf_hosted_zone_id
  tags = local.default_tags

  # Pass tagging-related values to satisfy required variables
  created_by     = var.created_by
  created_on     = var.created_on
  project_name   = var.project_name
  cost           = var.cost
  environment    = var.environment
}