variable "name" {
  type        = string
  description = "Application name (used for tagging and resource names)"
}

variable "image_id" {
  type        = string
  description = "AMI ID for the app instances"
}

variable "instance_type" {
  type        = string
  description = "Instance type for the app servers"
}

variable "iam_instance_profile_name" {
  type        = string
  description = "IAM instance profile name for app instances"
}

variable "desired_capacity" {
  type        = number
  description = "Desired number of app instances"
}

variable "min_size" {
  type        = number
  description = "Minimum number of app instances"
}

variable "max_size" {
  type        = number
  description = "Maximum number of app instances"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs where app servers will be deployed"
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of security group IDs to associate with the app servers"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to app resources"
}
