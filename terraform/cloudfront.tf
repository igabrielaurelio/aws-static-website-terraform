resource "aws_cloudfront_origin_access_control" "aws_static_website_s3" {

  name                              = local.project_name
  description                       = local.description
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"

}

resource "aws_cloudfront_distribution" "aws_static_website_distribution" {
  origin {
    domain_name              = aws_s3_bucket.s3_static_website.bucket_regional_domain_name
    origin_access_control_id = aws_cloudfront_origin_access_control.aws_static_website_s3.id
    origin_id                = local.s3_origin_id
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = local.description
  default_root_object = "index.html"

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = local.s3_origin_id

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    min_ttl                = 0
    default_ttl            = 3600
    max_ttl                = 86400
  }

  price_class = "PriceClass_200"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

    tags = local.common_tags

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}
