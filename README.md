# AWS Landing Zone with Terraform

A production-ready AWS landing zone built with Terraform. This is the foundation I set up for companies before migrating workloads from on-premises servers to AWS, so security, networking and monitoring are correct from day one instead of being fixed after go-live.

Built by [Nigam Yadav](https://www.linkedin.com/in/nigam-yadav-a2b286146), Senior DevOps Engineer with 8+ years in fintech and insurance, specialising in on-premises to cloud migration.

## The problem

Most migration problems are not caused by the application. They are caused by a weak foundation: flat networks, over-permissive IAM users, no audit trail, and no alarms until customers complain. Fixing these after migration means downtime and rework.

## What this landing zone creates

- **Networking:** VPC with public and private subnets across two availability zones, internet gateway, NAT gateway, route tables, and VPC flow logs
- **Identity:** IAM roles for admin, developer and read-only access with least-privilege policies, plus an EC2 instance role with no long-lived access keys
- **Audit:** CloudTrail logging all API activity to a locked-down S3 bucket with versioning and encryption
- **Monitoring:** CloudWatch alarms for high CPU, failed status checks and billing threshold, with SNS email alerts
- **State safety:** Remote Terraform state in S3 with DynamoDB locking and encryption

## Architecture

![AWS Landing Zone Architecture](docs/architecture.png)

## Repository structure

```
.
├── main.tf                  # Root module wiring everything together
├── variables.tf             # Inputs with sensible defaults
├── outputs.tf               # VPC, subnet and role outputs
├── backend.tf.example       # S3 + DynamoDB remote state example
├── modules/
│   ├── vpc/                 # VPC, subnets, NAT, flow logs
│   ├── iam/                 # Roles and least-privilege policies
│   ├── logging/             # CloudTrail and log bucket
│   └── monitoring/          # CloudWatch alarms and SNS alerts
└── examples/
    └── terraform.tfvars.example
```

## How to use

1. Copy `backend.tf.example` to `backend.tf` and set your state bucket and lock table.
2. Copy `examples/terraform.tfvars.example` to `terraform.tfvars` and adjust region, CIDR and alert email.
3. Run:

```bash
terraform init
terraform plan
terraform apply
```

Note: AWS billing metrics are published only in the us-east-1 region. If your landing zone runs in another region, create the billing alarm in us-east-1 or use AWS Budgets alerts instead.

Review the plan carefully before applying. The NAT gateway and flow logs have a small hourly and data cost; destroy the stack when you are done testing.

## Security decisions worth noting

- Workloads run in private subnets. Only the load balancer tier belongs in public subnets.
- No IAM users with access keys for applications. Everything uses roles.
- CloudTrail bucket blocks public access, enforces encryption and keeps versions, so audit history cannot be quietly changed.
- Billing alarm is part of the foundation, not an afterthought. Cost surprises kill migration projects.

## Need this for your company?

I help companies migrate from on-premises infrastructure to AWS safely, without downtime surprises: assessment and roadmap, landing zone setup, migration, Kubernetes and CI/CD.

Message me on WhatsApp: https://wa.me/919136174013
LinkedIn: https://www.linkedin.com/in/nigam-yadav-a2b286146
