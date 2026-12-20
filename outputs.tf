output "vpc_id" {
  description = "ID of the landing zone VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs for load balancers"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs for workloads"
  value       = module.vpc.private_subnet_ids
}

output "admin_role_arn" {
  description = "ARN of the admin role"
  value       = module.iam.admin_role_arn
}

output "developer_role_arn" {
  description = "ARN of the developer role"
  value       = module.iam.developer_role_arn
}

output "readonly_role_arn" {
  description = "ARN of the read-only role"
  value       = module.iam.readonly_role_arn
}

output "cloudtrail_bucket" {
  description = "S3 bucket receiving CloudTrail logs"
  value       = module.logging.cloudtrail_bucket
}

output "alerts_topic_arn" {
  description = "SNS topic used for alarms"
  value       = module.monitoring.alerts_topic_arn
}
