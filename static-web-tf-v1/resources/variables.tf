# Variables for the static web application deployment

# CloudFront variables
variable "region" {
  description = "AWS region"
  type        = string  
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "s3_bucket_domain_name" {
  type        = string
  description = "S3 bucket domain name"
}

variable "s3_bucket_website_endpoint" {
  type        = string
  description = "S3 website endpoint"
}

# Route53 variables
variable "domain_name" {
  description = "The domain name"
  type        = string
}

variable "cloudfront_distribution_domain_name" {
  type = string
}

variable "cloudfront_distribution_hosted_zone_id" {
  type = string
}

# ACM certificate ARN for CloudFront
variable "acm_certificate_arn" {
  description = "ARN of the ACM SSL certificate in us-east-1"
  type        = string
}

# S3 variables
variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

// Tags for all resources
variable "fqdn" {
  description = "Fully Qualified Domain Name"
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