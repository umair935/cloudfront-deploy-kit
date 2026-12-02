terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.80, < 7.0"
    }
  }

  # Uncomment to keep state in S3 instead of on your machine.
  # backend "s3" {
  #   bucket       = "my-terraform-state"
  #   key          = "static-site/terraform.tfstate"
  #   region       = "ap-south-1"
  #   use_lockfile = true
  # }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = var.project
      ManagedBy = "terraform"
    }
  }
}

# CloudFront certificates must live in us-east-1
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

module "site" {
  source = "../../modules/static-site"

  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }

  bucket_name            = var.bucket_name
  domain_name            = var.domain_name
  alternate_domain_names = var.alternate_domain_names
  hosted_zone_id         = var.hosted_zone_id
  price_class            = var.price_class
  spa_mode               = var.spa_mode
  comment                = "${var.project} static site"
}

module "deploy_role" {
  source = "../../modules/github-oidc"

  github_repository    = var.github_repository
  bucket_arn           = module.site.bucket_arn
  distribution_arn     = module.site.distribution_arn
  create_oidc_provider = var.create_oidc_provider
  role_name            = "${var.project}-github-deploy"
}
