# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

# EC2 Public IP
output "ec2_public_ip" {
  description = "Public IP of EC2 instance"
  value       = module.ec2.public_ip
}

# RDS Endpoint
output "rds_endpoint" {
  description = "RDS database endpoint"
  value       = module.rds.endpoint
}
