# Clean 4-Instance Architecture with 1 Control Node and 3 Subnodes

## Project Overview

This project provisions a four-instance AWS environment using Terraform. The architecture consists of one control node and three subnodes, providing a clean and scalable infrastructure foundation for distributed application deployment, configuration management, or cluster-based workloads.

## Architecture

```
                     Internet
                         │
                         ▼
                 ┌────────────────┐
                 │      VPC       │
                 └────────────────┘
                         │
                         ▼
                 ┌────────────────┐
                 │ Public Subnet  │
                 └────────────────┘
                         │
        ┌────────────────┼────────────────┐
        ▼                ▼                ▼
┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│ Control Node│  │  Subnode 1  │  │  Subnode 2  │
└─────────────┘  └─────────────┘  └─────────────┘
                         │
                         ▼
                 ┌─────────────┐
                 │  Subnode 3  │
                 └─────────────┘
```

## Features

- Infrastructure as Code (IaC) using Terraform
- Custom AWS VPC
- Public subnet configuration
- Security group configuration
- One control node
- Three subnodes
- Modular and repeatable deployment
- Easily scalable architecture

## Project Structure

```
CLEAN-4-INSTANCE-1-CONTOL-NODE-3-SUBNODES/
│
├── main.tf
├── vpc.tf
├── subnet.tf
├── security-group.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Prerequisites

Before deploying the infrastructure, ensure you have:

- AWS Account
- AWS CLI
- Terraform installed
- IAM user with appropriate permissions

Verify installations:

```bash
aws --version
terraform --version
```

## Deployment Steps

### Initialize Terraform

```bash
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Preview Infrastructure Changes

```bash
terraform plan
```

### Deploy Resources

```bash
terraform apply
```

Enter:

```bash
yes
```

when prompted.

## Verify Resources

View outputs:

```bash
terraform output
```

View managed resources:

```bash
terraform state list
```

## Destroy Infrastructure

To remove all AWS resources:

```bash
terraform destroy
```

Confirm with:

```bash
yes
```

## Technologies Used

- Terraform
- AWS EC2
- Amazon VPC
- Security Groups
- Infrastructure as Code (IaC)

## Security

The following files are excluded from version control:

- `.terraform/`
- `terraform.tfstate`
- `terraform.tfstate.backup`
- `terraform.tfvars`
- `terraform_key.pem`

Private keys and Terraform state files should never be committed to GitHub.

## Use Cases

This architecture can serve as a foundation for:

- Ansible environments
- Cluster-based applications
- Distributed systems
- Development and testing environments
- Configuration management platforms
- Cloud-native workloads

## Author

**Mayor Omot**

Cloud Software Engineer | AWS | Terraform | Infrastructure as Code (IaC)