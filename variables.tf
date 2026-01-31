# Global variables
variable "aws_region" {
  description = "AWS region to deploy infrastructure"
  default     = "ap-south-1"
}

variable "aws_access_key" {
  description = "Your AWS access key (optional for plan only)"
  default     = "FAKE_ACCESS_KEY"
}

variable "aws_secret_key" {
  description = "Your AWS secret key (optional for plan only)"
  default     = "FAKE_SECRET_KEY"
}

# VPC settings
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}

variable "private_cidrs" {
  type    = list(string)
  default = ["10.0.2.0/24"]
}
