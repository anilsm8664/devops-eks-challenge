
resource "aws_iam_role_policy" "github_terraform_read" {
  name = "github-terraform-read-access"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "ec2:Describe*",
          "eks:Describe*",
          "eks:List*",
          "iam:Get*",
          "iam:List*",
          "elasticloadbalancing:Describe*",
          "logs:Describe*",
          "logs:List*"
        ]

        Resource = "*"
      }
    ]
  })
}
