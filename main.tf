terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

resource "aws_iam_user" "sri_user" {
  name = "sri-terraform-user"
  tags = {
    Env       = "Practice"
    CreatedBy = "Sri"
  }
}

