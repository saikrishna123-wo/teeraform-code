# Assume domain already exists in Route 53

data "aws_route53_zone" "selected" {
  name         = var.domain_name
  private_zone = false
}