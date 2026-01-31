variable "subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "ec2_sg_id" {
  description = "SG of EC2 to allow DB access"
  type        = string
}
