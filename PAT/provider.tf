provider "aws" {
  region = "us-east-2"
  assume_role {
    role_arn     = "arn:aws:iam::887690967667:role/TerraformExecutionRole1"
    session_name = "TerraformDeploymentSession"
  }
}

provider "aws" {
    region = "us-east-1"
    alias = "region-east-prod"
    profile = ""
    assume_role {
        role_arn = "arn:aws:iam::887690967667:role/TerraformExecutionRole1"
        session_name = "TerraformDeploymentSession"
    }
}

provider "aws" {
    region = "us-west-1"
    alias = "region-west-prod"
    assume_role {
        role_arn = "arn:aws:iam::887690967667:role/TerraformExecutionRole1"
        session_name = "TerraformDeploymentSession"
    }
}


terraform {
  backend "s3" {
    bucket         = "company-production-tfstate-20260710"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "company-production-tflocks1"
    role_arn       = "arn:aws:iam::887690967667:role/TerraformExecutionRole1"
  }
}
