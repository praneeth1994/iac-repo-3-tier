output "launch_template_id" {
  value       = aws_launch_template.web_lt.id
  description = "ID of the web launch template."
}

output "autoscaling_group_name" {
  value       = aws_autoscaling_group.web_asg.name
  description = "Name of the web autoscaling group."
}
