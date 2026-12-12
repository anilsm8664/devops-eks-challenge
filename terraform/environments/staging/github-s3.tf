resource "aws_iam_role_policy" "github_s3" {
  name = "github-s3-terraform-state"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ]

        Resource = "arn:aws:s3:::devops-eks-terraform-state-301797307166"
      },
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = [
          "arn:aws:s3:::devops-eks-terraform-state-301797307166/dev/terraform.tfstate",
          "arn:aws:s3:::devops-eks-terraform-state-301797307166/dev/terraform.tfstate.tflock"
        ]
      }
    ]
  })
}