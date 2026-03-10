terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  # This dynamically sets the region based on the Backstage form
  region = "us-east-1"

  # Applies these tags to every resource automatically
  default_tags {
    tags = {
      Client      = "client-A"
      ManagedBy   = "Backstage"
    }
  }
}
