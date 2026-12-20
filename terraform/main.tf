# ============================================================================
# main.tf — Terraform config and provider
#
# HOW TERRAFORM WORKS (quick primer):
#   - Terraform reads all .tf files in this directory
#   - "terraform init" downloads the AWS provider plugin
#   - "terraform plan" shows what it WOULD create/change (dry run)
#   - "terraform apply" actually creates/changes the resources
#   - "terraform destroy" tears everything down
#   - State is tracked in terraform.tfstate (local file or S3 backend)
# ============================================================================

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Shared state bucket. The backend region is the BUCKET's region (us-west-2),
  # independent of var.aws_region (us-east-2), where the resources live.
  # Auth comes from the environment (AWS_PROFILE=mco locally, OIDC in CI).
  backend "s3" {
    bucket       = "mco-terraform-state"
    key          = "mco-ghcnd/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}

# The AWS provider — tells terraform which region and credentials to use
provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile

  # Cost tags (mco-aws asset catalog). common_tags is unchanged.
  default_tags {
    tags = {
      Stack     = "mco-ghcnd"
      IndexCode = var.index_code
    }
  }
}
