variable "name" {
  type        = string
  description = "Name prefix for DB resources."
}

variable "subnet_ids" {
  type        = list(string)
  description = "Private subnets for the DB subnet group."
}

variable "vpc_security_group_ids" {
  type        = list(string)
  default     = []
  description = "Security groups to attach to the RDS instance (db_sg)."
}

variable "allocated_storage" {
  type        = number
  default     = 20
  description = "Allocated storage in GB for RDS."
}

variable "engine" {
  type        = string
  default     = "mysql"
  description = "Database engine (e.g., mysql, postgres)."
}

variable "engine_version" {
  type        = string
  default     = "8.0"
  description = "Database engine version."
}

variable "instance_class" {
  type        = string
  default     = "db.t3.micro"
  description = "RDS instance class."
}

variable "db_name" {
  type        = string
  description = "Name of the initial database to create."
}

variable "db_username" {
  type        = string
  description = "Master username for RDS."
}

variable "db_password" {
  type        = string
  description = "Master user password for RDS."
  sensitive   = true
}

variable "skip_final_snapshot" {
  type        = bool
  default     = true
  description = "Whether to skip final snapshot on destroy."
}

variable "publicly_accessible" {
  type        = bool
  default     = false
  description = "Whether the RDS instance is publicly accessible."
}

variable "multi_az" {
  type        = bool
  default     = false
  description = "Whether the RDS instance is multi-AZ."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to DB resources."
}
