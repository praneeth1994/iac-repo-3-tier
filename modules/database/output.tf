output "db_instance_id" {
  value       = aws_db_instance.rds.id
  description = "RDS instance id."
}

output "db_endpoint" {
  value       = aws_db_instance.rds.endpoint
  description = "RDS instance endpoint address."
}

output "db_subnet_group_name" {
  value       = aws_db_subnet_group.db_subnets.name
  description = "DB subnet group name."
}