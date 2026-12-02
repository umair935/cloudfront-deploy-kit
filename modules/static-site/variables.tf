variable "bucket_name" {
  description = "Globally unique name for the S3 bucket that holds the site files."
  type        = string
}

variable "domain_name" {
  description = "Custom domain such as www.example.com. Leave null to use the CloudFront domain."
  type        = string
  default     = null
}

variable "alternate_domain_names" {
  description = "Extra names for the same site, such as example.com when domain_name is www.example.com."
  type        = list(string)
  default     = []
}

variable "hosted_zone_id" {
  description = "Route 53 hosted zone for domain_name. Required when domain_name is set."
  type        = string
  default     = null

  validation {
    condition     = var.hosted_zone_id == null || can(regex("^Z[A-Z0-9]+$", var.hosted_zone_id))
    error_message = "hosted_zone_id must look like Z0123456789ABCDEFGHIJ."
  }
}

variable "price_class" {
  description = "CloudFront price class. PriceClass_200 includes Asia and the Middle East."
  type        = string
  default     = "PriceClass_200"

  validation {
    condition     = contains(["PriceClass_100", "PriceClass_200", "PriceClass_All"], var.price_class)
    error_message = "price_class must be PriceClass_100, PriceClass_200 or PriceClass_All."
  }
}

variable "spa_mode" {
  description = "Serve index.html for unknown paths, for single-page apps with client-side routing."
  type        = bool
  default     = false
}

variable "enable_versioning" {
  description = "Keep previous versions of site files in S3."
  type        = bool
  default     = false
}

variable "force_destroy" {
  description = "Allow terraform destroy to delete the bucket even if it still has files."
  type        = bool
  default     = false
}

variable "comment" {
  description = "Description shown on the CloudFront distribution."
  type        = string
  default     = "Static site"
}

variable "tags" {
  description = "Tags added to every resource that supports them."
  type        = map(string)
  default     = {}
}
