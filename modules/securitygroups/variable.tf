variable "name" {
  type        = string
  description = "Base name for security groups"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where security groups will be created"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to security groups"
}
