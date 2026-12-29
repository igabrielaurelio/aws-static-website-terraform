output "cloudfront_distribution_domain_name" {

  description = "Link de acesso ao CloudFront Distribution"
  value       = aws_cloudfront_distribution.aws_static_website_distribution.domain_name
  
}
