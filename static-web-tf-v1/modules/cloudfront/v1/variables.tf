# CloudFront distribution for serving static content from an S3 bucket
variable "domain_name" {
  type        = string
  description = "FQDN (e.g., dev.example.com) to use as CloudFront alias"
}

variable "acm_certificate_arn" {
  type        = string
  description = "ARN of the ACM SSL certificate in us-east-1"
}

variable "s3_bucket_domain_name" {
  type        = string
  description = "S3 bucket domain name (for CloudFront origin)"
}

variable "s3_bucket_website_endpoint" {
  type        = string
  description = "S3 website endpoint (for redirect/failover if needed)"
}

// Tags for all resources
variable "fqdn" {
  description = "Fully Qualified Domain Name"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
}
variable "environment" {
  type        = string
  description = "Environment name, e.g. dev, staging, prod"
}
variable "created_by" {
  type        = string
  description = "User who created the resources"
}
variable "created_on" {
  type        = string
  description = "Timestamp when the resources were created"
}
variable "cost" {
  type        = string
  description = "Cost center for the project"
}

