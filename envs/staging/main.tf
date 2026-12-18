terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # The bucket and region come from -backend-config, so the account id stays out of
  # Git. use_lockfile locks the state with an S3 object, so no DynamoDB table.
  backend "s3" {
    key          = "staging/terraform.tfstate"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      project     = "aws-terraform-platform"
      environment = "staging"
      managed-by  = "terraform"
    }
  }
}

module "network" {
  source = "../../modules/network"

  name       = "uptime-staging"
  cidr_block = "10.20.0.0/16"
}

module "uptime_api" {
  source = "../../modules/uptime-api"

  name               = "uptime-staging"
  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
  image              = var.image
  api_desired_count  = 2
  certificate_arn    = var.certificate_arn
}
