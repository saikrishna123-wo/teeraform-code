module "cloudfront" {
  source                     = "../modules/cloudfront/v1"
  s3_bucket_domain_name      = module.s3.bucket_domain_name
  s3_bucket_website_endpoint = module.s3.website_endpoint
  domain_name                = local.fqdn
  acm_certificate_arn        = var.acm_certificate_arn
  fqdn                       = local.fqdn
  tags                       = local.default_tags

  # Pass tagging-related values to satisfy required variables
  created_by     = var.created_by
  created_on     = var.created_on
  project_name   = var.project_name
  cost           = var.cost
  environment    = var.environment
}
