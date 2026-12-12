terraform {
  backend "s3" {
    bucket       = "devops-eks-terraform-state-301797307166"
    key          = "dev/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
