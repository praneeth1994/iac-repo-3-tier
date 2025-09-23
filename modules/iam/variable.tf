variable "name" {
  type        = string
  description = "Base name for IAM resources (prefix)."
}

variable "additional_policy_arns" {
  type        = list(string)
  default     = []
  description = "List of additional AWS managed policy ARNs to attach to the role."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to IAM role."
}