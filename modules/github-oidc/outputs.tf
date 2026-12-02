output "role_arn" {
  description = "Role ARN to put in the AWS_ROLE_ARN repository variable."
  value       = aws_iam_role.deploy.arn
}
