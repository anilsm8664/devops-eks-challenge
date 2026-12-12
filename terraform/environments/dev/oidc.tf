# 1. Create GitHub OIDC Provider
resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]
}

# 2. Create GitHub Actions IAM Role
resource "aws_iam_role" "github_actions" {
  name = "devops-github-actions-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Federated = aws_iam_openid_connect_provider.github.arn
      }

      Action = "sts:AssumeRoleWithWebIdentity"

      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
        }

        StringLike = {
          "token.actions.githubusercontent.com:sub" = "repo:anilsm8664@337565686/devops-eks-challenge@1491678372:ref:refs/heads/main"
        }
      }
    }]
  })
}

# 3. Allow GitHub Actions to push images to ECR
resource "aws_iam_role_policy_attachment" "github_ecr" {
  role = aws_iam_role.github_actions.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}

# 4. Allow GitHub Actions to access EKS information
resource "aws_iam_role_policy" "github_eks" {
  name = "github-eks-access"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"
      Action = [
        "eks:DescribeCluster"
      ]
      Resource = "*"
    }]
  })
}

# 5. Display GitHub Actions Role ARN
output "github_actions_role_arn" {
  value = aws_iam_role.github_actions.arn
}