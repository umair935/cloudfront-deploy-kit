variable "project" {
  description = "Short name used in resource names and tags."
  type        = string
  default     = "static-site"
}

variable "region" {
  description = "Region for the S3 bucket. ap-south-1 (Mumbai) is the closest to Pakistan."
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name."
  type        = string
}

variable "github_repository" {
  description = "Repository that deploys the site, as owner/name."
  type        = string
}

variable "domain_name" {
  description = "Optional custom domain, for example www.example.com."
  type        = string
  default     = null
}

variable "alternate_domain_names" {
  description = "Optional extra domain names."
  type        = list(string)
  default     = []
}

variable "hosted_zone_id" {
  description = "Route 53 zone ID, required with a custom domain."
  type        = string
  default     = null
}

variable "price_class" {
  description = "CloudFront price class."
  type        = string
  default     = "PriceClass_200"
}

variable "spa_mode" {
  description = "Serve index.html for unknown paths."
  type        = bool
  default     = false
}

variable "create_oidc_provider" {
  description = "Set to false if the AWS account already has the GitHub OIDC provider."
  type        = bool
  default     = true
}
