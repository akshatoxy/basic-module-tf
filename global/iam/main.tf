resource "aws_iam_policy" "readonly_ec2" {
  name        = "readonly-ec2-policy"
  path        = "/"
  description = "Allows read-only EC2 discovery actions for application automation"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "ec2:Describe*",
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}
