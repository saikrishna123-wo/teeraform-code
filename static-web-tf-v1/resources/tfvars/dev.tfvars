# Variables for the static web application deployment

# CloudFront variables
region= "us-east-1"
project_name= "webapp"


# Route53 variables
domain_name= "example.com"
acm_certificate_arn = "arn:aws:acm:us-east-1:xx651xxxxxx:certificate/6fc064ac-3f1a-47a4-89fd-b7977f8d7b0c"

# tags for all resources
environment= "dev"
created_by= "Tech N"
created_on= "05-30-2025"
cost= "IgP"
# tags = {
#   "Project"     = var.project_name
#   "Environment" = var.environment
#   "CreatedBy"   = var.created_by
#   "CreatedOn"   = var.created_on
#   "CostCenter"  = var.cost
#   "Domain"      = var.domain_name
#   "Terraform"   = "true"
# }