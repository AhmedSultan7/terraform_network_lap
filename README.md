# Terraform AWS Network Lab

A hands-on AWS networking project built with **Terraform** to practice Infrastructure as Code (IaC), AWS VPC networking, and reusable Terraform configurations.

The project progressively builds a multi-AZ AWS network consisting of public, private application, and private database subnets.

## Architecture

The VPC uses the CIDR block:

```text
10.0.0.0/16
```

The network is distributed across two Availability Zones.

| Tier | Subnet | CIDR | Purpose |
|---|---|---|---|
| Public | public-a | `10.0.1.0/24` | Load balancers, NAT Gateway, bastion |
| Public | public-b | `10.0.2.0/24` | Public redundancy |
| Application | private-app-a | `10.0.11.0/24` | Application workloads |
| Application | private-app-b | `10.0.12.0/24` | Application workloads |
| Database | private-db-a | `10.0.21.0/24` | Database workloads |
| Database | private-db-b | `10.0.22.0/24` | Database workloads |

### Network Flow

```text
                         Internet
                            |
                     Internet Gateway
                            |
              +-------------+-------------+
              |           VPC             |
              |       10.0.0.0/16         |
              |                           |
       +------+-------+           +-------+------+
       |  Public-A    |           |   Public-B   |
       | 10.0.1.0/24  |           | 10.0.2.0/24  |
       +------+-------+           +--------------+
              |
         NAT Gateway
              |
       +------+-------+           +--------------+
       | Private-App-A|           | Private-App-B|
       |10.0.11.0/24  |           |10.0.12.0/24  |
       +--------------+           +--------------+

       +--------------+           +--------------+
       | Private-DB-A |           | Private-DB-B |
       |10.0.21.0/24  |           |10.0.22.0/24  |
       +--------------+           +--------------+
```

Public subnets use the Internet Gateway for internet connectivity. Private application subnets use the NAT Gateway for outbound connectivity, while the database tier does not have a default internet route.

## Infrastructure

The project provisions and manages:

- AWS VPC
- 6 subnets across 2 Availability Zones
- Internet Gateway
- Elastic IP
- NAT Gateway
- Public and private route tables
- Routes and route table associations
- Security groups
- Terraform variables and outputs
- Reusable Terraform modules
- Remote Terraform state

## Project Progression

### Stage 1 — Public Network

Build the initial network:

- VPC
- Two public subnets
- Internet Gateway
- Public route table

### Stage 2 — Private Application Network

Extend the network with:

- Private application subnets
- NAT Gateway
- Private application route table

### Stage 3 — Terraform Refactoring

Refactor the configuration to make it more dynamic and reusable.

Practiced concepts include:

- `for_each`
- `cidrsubnet()`
- `locals`
- `data "aws_availability_zones"`

The goal is to avoid unnecessarily duplicating resources and hardcoding Availability Zones.

### Stage 4 — Database Tier

Add the isolated database layer:

- Private database subnets
- Security groups
- Terraform outputs
- VPC and subnet IDs

### Stage 5 — Reusable Infrastructure

Refactor the network into a reusable Terraform module and configure remote Terraform state with an S3-based backend and state locking.

## Terraform Structure

```text
terraform_network_lap/
├── providers.tf
├── variables.tf
├── main.tf
├── outputs.tf
├── terraform.tfvars
├── .gitignore
└── README.md
```

As the project progresses into the module stage, the structure will be refactored accordingly.

The project uses variables for CIDR configuration, a pinned Terraform provider version, and common resource tags.

## Terraform Workflow

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Apply the infrastructure:

```bash
terraform apply
```

Destroy the infrastructure when finished:

```bash
terraform destroy
```

## Tagging

Resources use common tags such as:

```text
Name
Environment
ManagedBy = "terraform"
```

Terraform provider `default_tags` is used where appropriate to avoid repeating common tags across resources.

## Security & Cost

- AWS root credentials are not used.
- IAM access follows the principle of least privilege.
- Terraform state files are excluded from Git.
- Secrets are not committed to the repository.
- `terraform fmt` and `terraform validate` are used during development.
- `terraform plan` is reviewed before applying infrastructure.

The NAT Gateway is used for learning purposes and should be destroyed when the lab is no longer needed to avoid unnecessary AWS charges.

## Learning Objectives

This project is intended to build practical experience with:

- AWS VPC architecture
- CIDR and subnet design
- Availability Zones
- Internet Gateway
- NAT Gateway
- Route tables and routing
- Security groups
- Terraform variables and outputs
- Terraform `for_each`
- Terraform `locals`
- `cidrsubnet()`
- Dynamic AWS data sources
- Terraform modules
- Remote state

## Scope

This project focuses on the core networking and Terraform objectives above.

The following items are **not part of the main project**:

- VPC Flow Logs
- VPC endpoints
- Private EC2 internet-connectivity testing

These are treated as bonus exercises and are outside the main project scope.

## Status

🚧 **In Progress**
