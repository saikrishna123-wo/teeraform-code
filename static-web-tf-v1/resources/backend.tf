# state.tf
terraform {
  backend "s3" {
    bucket = "s3-infrastructure"
    key    = "terraform.tfstate"
    region = "us-east-1"
    workspace_key_prefix = "gitlab/apps/website"
  }
}
