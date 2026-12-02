variable "github_repository" {
  description = "Repository allowed to deploy, as owner/name."
  type        = string

  validation {
    condition     = can(regex("^[\\w.-]+/[\\w.-]+$", var.github_repository))
    error_message = "github_repository must look like owner/name."
  }
}

variable "branch" {
  description = "Branch whose workflows may deploy."
  type        = string
  default     = "main"
}

variable "role_name" {
  description = "Name of the IAM role GitHub Actions assumes."
  type        = string
  default     = "github-deploy-static-site"
}

variable "bucket_arn" {
  description = "ARN of the site bucket."
  type        = string
}

variable "distribution_arn" {
  description = "ARN of the CloudFront distribution to invalidate."
  type        = string
}

variable "create_oidc_provider" {
  description = "Create the GitHub OIDC provider. Set to false if the account already has one."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags added to the role and provider."
  type        = map(string)
  default     = {}
}
