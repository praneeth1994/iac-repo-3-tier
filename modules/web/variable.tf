variable "name" {
  type        = string
  description = "Name prefix for web resources."
}

variable "image_id" {
  type        = string
  description = "AMI id for web instances (required)."
}

variable "instance_type_web" {
  type        = string
  default     = "t3.micro"
  description = "Instance type for web instances."
}

variable "iam_instance_profile_name" {
  type        = string
  description = "Name of IAM instance profile to attach to instances."
}

variable "key_pair_name" {
  type        = string
  default     = ""
  description = "Optional key pair name for SSH."
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security groups for web instances (usually web_sg)."
}

variable "subnet_ids" {
  type        = list(string)
  description = "Public subnet ids for the web ASG."
}

variable "target_group_arns" {
  type        = list(string)
  default     = []
  description = "List of target group ARNs to register with ASG."
}

variable "desired_capacity_web" {
  type        = number
  default     = 1
  description = "Desired capacity for web ASG."
}

variable "min_size_web" {
  type        = number
  default     = 1
  description = "Min size for web ASG."
}

variable "health_check_type" {
  type        = string
  default     = "ELB"
  description = "Health check type for web ASG."
}

variable "user_data_vars" {
  type        = map(string)
  default     = {}
  description = "Variables to pass into the user_data_template."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to launch template instances."
}
