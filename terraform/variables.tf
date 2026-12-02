variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Free-tier EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ecr_repo_name" {
  description = "Name of the existing ECR repository"
  type        = string
  default     = "devsecops-app-repo"
}