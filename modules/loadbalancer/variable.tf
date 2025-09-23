variable "name" {
  type        = string
  description = "Name prefix for ALB resources."
}

variable "vpc_id" {
  type        = string
  description = "VPC id where target group will be created."
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs for the ALB (public subnets)."
}

variable "security_group_ids" {
  type        = list(string)
  description = "List with ALB security group ids."
}

variable "internal" {
  type        = bool
  default     = false
  description = "Whether the ALB is internal."
}

variable "target_group_port" {
  type        = number
  default     = 80
  description = "Port for target group."
}

variable "target_group_protocol" {
  type        = string
  default     = "HTTP"
  description = "Protocol for target group."
}

variable "health_check_path" {
  type        = string
  default     = "/"
  description = "Health check path for the target group."
}

variable "health_check_interval" {
  type        = number
  default     = 30
  description = "Health check interval in seconds."
}

variable "health_check_timeout" {
  type        = number
  default     = 5
  description = "Health check timeout in seconds."
}

variable "health_check_healthy_threshold" {
  type        = number
  default     = 2
  description = "Healthy threshold for health check."
}

variable "health_check_unhealthy_threshold" {
  type        = number
  default     = 2
  description = "Unhealthy threshold for health check."
}

variable "create_http_listener" {
  type        = bool
  default     = true
  description = "Create HTTP listener (true/false)."
}

variable "http_listener_port" {
  type        = number
  default     = 80
  description = "Port for the HTTP listener."
}

variable "http_listener_protocol" {
  type        = string
  default     = "HTTP"
  description = "Protocol for the HTTP listener."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to ALB resources."
}
