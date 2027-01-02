terraform{
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
    backend "s3" {
        bucket = "terraform-state-aws-cloudfront-static-website-23456789"
        key    = "terraform.tfstate"
        region = "us-east-1"
    }
}
