output "alb_arn" {
  value       = aws_lb.alb.arn
  description = "ARN of the Application Load Balancer."
}

output "alb_dns_name" {
  value       = aws_lb.alb.dns_name
  description = "DNS name of the ALB."
}

output "target_group_arn" {
  value       = aws_lb_target_group.web_tg.arn
  description = "ARN of the target group for web tier."
}

output "listener_arn" {
  value       = length(aws_lb_listener.http) > 0 ? aws_lb_listener.http[0].arn : ""
  description = "ARN of the HTTP listener (empty if not created)."
}
