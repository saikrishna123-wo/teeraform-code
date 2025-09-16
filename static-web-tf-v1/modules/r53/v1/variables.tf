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