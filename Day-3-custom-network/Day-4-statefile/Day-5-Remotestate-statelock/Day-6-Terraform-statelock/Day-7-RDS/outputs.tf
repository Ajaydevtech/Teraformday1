output "rds_endpoint" {
  description = "Private MySQL endpoint. Reachable only from within the VPC."
  value       = aws_db_instance.mysql.endpoint
}

output "rds_address" {
  description = "Private DNS hostname for the MySQL instance."
  value       = aws_db_instance.mysql.address
}

output "rds_port" {
  description = "MySQL port."
  value       = aws_db_instance.mysql.port
}

output "master_secret_arn" {
  description = "Secrets Manager ARN containing the RDS-managed master credentials."
  value       = aws_db_instance.mysql.master_user_secret[0].secret_arn
}

output "vpc_id" {
  description = "VPC containing the private RDS instance."
  value       = aws_vpc.rds.id
}
