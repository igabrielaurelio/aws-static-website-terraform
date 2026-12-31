resource "aws_s3_bucket" "s3_static_website" {
  
  bucket = "s3-static-website-cloudfront-1234567890"

    tags = local.common_tags

}

resource "aws_s3_bucket_public_access_block" "s3_static_website_public_access_block" {
  
  bucket = aws_s3_bucket.s3_static_website.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

}

resource "aws_s3_bucket_versioning" "s3_static_website_versioning" {
  
  bucket = aws_s3_bucket.s3_static_website.id

  versioning_configuration {
    status = "Enabled"
  }
}

  resource "aws_s3_bucket_policy" "s3_static_website_policy" {
    
    bucket = aws_s3_bucket.s3_static_website.id
  
    policy = jsonencode({
      Version = "2012-10-17"
      Statement = [
        {
          Effect = "Allow"
          Principal = {
            Service = "cloudfront.amazonaws.com"
          }
          Action = "s3:GetObject"
          Resource = "${aws_s3_bucket.s3_static_website.arn}/*"
          Condition = {
            StringEquals = {
              "AWS:SourceArn" = aws_cloudfront_distribution.aws_static_website_distribution.arn
            }
          }
        }
      ]
    })
  }


