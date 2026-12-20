output "admin_role_arn" { value = aws_iam_role.admin.arn }
output "developer_role_arn" { value = aws_iam_role.developer.arn }
output "readonly_role_arn" { value = aws_iam_role.readonly.arn }
