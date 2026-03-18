terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  # Sin credenciales aquí.
  # Terraform las lee de variables de entorno:
  #   export AWS_ACCESS_KEY_ID="AKIA..."
  #   export AWS_SECRET_ACCESS_KEY="..."
  # O de ~/.aws/credentials si hiciste aws configure
  default_tags {
    tags = {
      ManagedBy = "terraform"
      Project   = "devops-lab1"
    }
  }
}