locals {

    project_name = "aws-cloudfront-static-website"
    environment  = "dev"
    managed_by    = "terraform"
    s3_origin_id = "s3-static-website-origin"
    description = "projeto aws-cloudfront-static-website"

    common_tags = {
        Project     = local.project_name
        Environment = local.environment
        managed_by   = local.managed_by
    }
}
