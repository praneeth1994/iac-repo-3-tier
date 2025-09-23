output "ec2_role_name" {
  value       = aws_iam_role.ec2_role.name
  description = "Name of the created EC2 IAM role."
}

output "ec2_instance_profile_name" {
  value       = aws_iam_instance_profile.ec2_profile.name
  description = "EC2 instance profile name to use in launch templates."
}