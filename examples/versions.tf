terraform {
  required_version = "~> 1.2"
  # the configuration for this backend will be set by the GitHub Action
  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4, < 6"
    }
    null = {
      source  = "hashicorp/null"
      version = ">= 3"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      jumbo_env       = var.env
      jumbo_component = var.jumbo_component
    }
  }
}
