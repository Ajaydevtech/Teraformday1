variable "aws_region" {
  description = "AWS region for the RDS deployment."
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Unique identifier prefix for the RDS resources."
  type        = string
  default     = "day-7-rds"
}

variable "database_name" {
  description = "Initial MySQL database name."
  type        = string
  default     = "appdb"
}

variable "master_username" {
  description = "RDS master username."
  type        = string
  default     = "dbadmin"
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "mysql_engine_version" {
  description = "MySQL engine version."
  type        = string
  default     = "8.0"
}
