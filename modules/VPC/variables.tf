variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_cidrs" {
  description = "List of public subnet CIDRs"
  type        = list(string)
}

variable "private_cidrs" {
  description = "List of private subnet CIDRs"
  type        = list(string)
}
