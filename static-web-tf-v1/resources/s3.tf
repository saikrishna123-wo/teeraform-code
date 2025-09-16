module "s3" {
  source      = "../modules/s3/v1"
  bucket_name = "${var.project_name}-${var.environment}-web-bucket"
  tags        = local.default_tags

  # Pass tagging-related values to satisfy required variables
  created_by     = var.created_by
  created_on     = var.created_on
  project_name   = var.project_name
  cost           = var.cost
  environment    = var.environment
  region         = var.region
}