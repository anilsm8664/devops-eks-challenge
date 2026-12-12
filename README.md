# AWS EKS DevOps Challenge

## 1. Project Overview

This project demonstrates containerization, Infrastructure as Code, CI/CD automation and Kubernetes deployment using AWS.

The application consists of two Node.js microservices:

- Patient Service
- Appointment Service

## 2. Technologies Used

- AWS: VPC, EC2, EKS, ECR, IAM, S3
- Terraform: Infrastructure provisioning
- Docker: Application containerization
- Kubernetes: Application orchestration
- GitHub Actions: CI/CD automation
- CloudWatch: Monitoring and logging
- Splunk and Dynatrace: Monitoring integration

## 3. Architecture

Developer → GitHub → GitHub Actions → Docker Build → Amazon ECR → Amazon EKS → Kubernetes Services → Applications

Terraform provisions the AWS infrastructure. S3 stores Terraform state, with state locking configured for collaboration.

## 4. Microservices

### Patient Service
Node.js application providing patient-related endpoints.

### Appointment Service
Node.js application providing appointment-related endpoints.

## 5. Terraform Environments

- Dev
- Staging
- Production

Terraform provisions the VPC, subnets, IAM roles and EKS infrastructure.

## 6. CI/CD Pipeline

1. Developer pushes code to GitHub.
2. GitHub Actions builds Docker images.
3. Images are pushed to Amazon ECR.
4. Kubernetes manifests are deployed to EKS.
5. Deployment status is checked.

## 7. Monitoring and Logging

- CloudWatch for AWS and EKS logging.
- Splunk integration for centralized log analysis.
- Dynatrace integration for application performance monitoring.

## 8. Deployment Status

Infrastructure provisioning and application deployment will be documented after deployment and testing are completed.
