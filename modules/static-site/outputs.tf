output "bucket_name" {
  description = "Name of the S3 bucket to upload site files to."
  value       = aws_s3_bucket.site.id
}

output "bucket_arn" {
  description = "ARN of the site bucket."
  value       = aws_s3_bucket.site.arn
}

output "distribution_id" {
  description = "CloudFront distribution ID, used for cache invalidation."
  value       = aws_cloudfront_distribution.site.id
}

output "distribution_arn" {
  description = "CloudFront distribution ARN."
  value       = aws_cloudfront_distribution.site.arn
}

output "site_url" {
  description = "URL of the site."
  value       = "https://${var.domain_name != null ? var.domain_name : aws_cloudfront_distribution.site.domain_name}"
}
