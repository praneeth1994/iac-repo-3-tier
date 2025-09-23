output "alb_sg_id" {
  value       = aws_security_group.alb.id
  description = "ALB security group ID"
}

output "web_sg_id" {
  value       = aws_security_group.web.id
  description = "Web tier security group ID"
}

output "app_sg_id" {
  value       = aws_security_group.app.id
  description = "App tier security group ID"
}

output "db_sg_id" {
  value       = aws_security_group.db.id
  description = "Database security group ID"
}
