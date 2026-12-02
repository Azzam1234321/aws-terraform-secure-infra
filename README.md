# AWS Secure Infrastructure with Terraform & Checkov (DevSecOps)

![Terraform DevSecOps Pipeline](https://github.com/Azzam1234321/aws-terraform-secure-infra/actions/workflows/terraform-security.yml/badge.svg)

## 📌 Project Overview
This project provisions a hardened, production-style AWS infrastructure using **Terraform (Infrastructure as Code)** to automatically deploy a containerized application pulled from **Amazon ECR**. It integrates automated **IaC Security Scanning (Checkov)** via **GitHub Actions** to enforce cloud security best practices before deployment.

---

## 🏗️ Architecture & Components
The infrastructure is modularized across 6 Terraform configuration files inside `/terraform`:
- **Custom VPC (`network.tf`)**: Isolated Virtual Private Cloud with a Public Subnet, Internet Gateway, and Route Table.
- **Least-Privilege Security Group (`network.tf`)**: Strictly allows inbound traffic only on application port `8080` (no open SSH port `22`).
- **Keyless Authentication (`iam.tf`)**: Dedicated IAM Role & Instance Profile (`AmazonEC2ContainerRegistryReadOnly`) allowing EC2 to pull Docker images from AWS ECR without storing static AWS credentials.
- **Hardened EC2 Compute (`main.tf`)**: `t3.micro` (Free Tier) running Amazon Linux 2023 with automated `user_data` bootstrapping (Docker installation, ECR login, image pull, and container launch).

---

## 🛡️ Security Controls Implemented
| Security Control | Implementation Details |
| :--- | :--- |
| **IMDSv2 Enforcement** | `http_tokens = "required"` enabled on EC2 to prevent SSRF metadata attacks. |
| **Encryption at Rest** | Root EBS volume encrypted (`encrypted = true`) by default. |
| **Zero Hardcoded Secrets** | EC2 authenticates to ECR via IAM Instance Profile; Terraform state files (`*.tfstate`) are excluded via `.gitignore`. |
| **Automated IaC Scanning** | GitHub Actions runs `terraform validate` and **Checkov** on every push and pull request. |
| **Cost Governance** | Fully reproducible lifecycle (`terraform apply` / `terraform destroy`) keeping AWS billing at **$0.00**. |

---

## 📂 Repository Structure
```text
aws-terraform-secure-infra/
├── .github/
│   └── workflows/
│       └── terraform-security.yml   # CI Pipeline: Terraform Validate + Checkov Scan
├── terraform/
│   ├── providers.tf                 # AWS Provider & Terraform version constraints
│   ├── variables.tf                 # Configurable region, instance type, ECR repo
│   ├── network.tf                   # VPC, Subnet, IGW, Route Table, Security Group
│   ├── iam.tf                       # EC2 IAM Role & ECR ReadOnly Instance Profile
│   ├── main.tf                      # Hardened EC2 Instance & Docker user_data script
│   └── outputs.tf                   # Public IP & live application URL
├── .gitignore                       # Blocks .terraform/ and *.tfstate files
└── README.md
---

## 📸 Live Deployment Proof

### AWS EC2 Instance Running (Provisioned by Terraform)
![EC2 Running](images/ec2-running.jpg)

### Live Containerized App (Pulled from ECR)
![App Live](images/app-live.jpg)