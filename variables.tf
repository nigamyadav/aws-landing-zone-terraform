variable "aws_region" {
  description = "AWS region for the landing zone"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Short project name used in resource names and tags"
  type        = string
  default     = "landing-zone"
}

variable "environment" {
  description = "Environment name, for example prod, staging or dev"
  type        = string
  default     = "prod"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones for subnets"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "single_nat_gateway" {
  description = "Use one NAT gateway to save cost in non-production. Set false for production resilience."
  type        = bool
  default     = true
}

variable "alert_email" {
  description = "Email address that receives CloudWatch and billing alerts"
  type        = string
}

variable "monthly_budget_usd" {
  description = "Monthly billing alarm threshold in USD"
  type        = number
  default     = 100
}
