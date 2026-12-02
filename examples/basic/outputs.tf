output "site_url" {
  description = "Open this once the distribution has deployed."
  value       = module.site.site_url
}

output "bucket_name" {
  description = "Set as the S3_BUCKET repository variable."
  value       = module.site.bucket_name
}

output "distribution_id" {
  description = "Set as the CLOUDFRONT_DISTRIBUTION_ID repository variable."
  value       = module.site.distribution_id
}

output "deploy_role_arn" {
  description = "Set as the AWS_ROLE_ARN repository variable."
  value       = module.deploy_role.role_arn
}
