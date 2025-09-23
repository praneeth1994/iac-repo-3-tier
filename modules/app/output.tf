output "launch_template_id" {
  value       = aws_launch_template.app_lt.id
  description = "ID of the app launch template."
}

output "autoscaling_group_name" {
  value       = aws_autoscaling_group.app_asg.name
  description = "Name of the app autoscaling group."
}
