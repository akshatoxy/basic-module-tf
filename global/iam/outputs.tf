output "readonly_ec2_policy_arn" {
  description = "ARN of the shared read-only EC2 IAM policy"
  value       = aws_iam_policy.readonly_ec2.arn
}
