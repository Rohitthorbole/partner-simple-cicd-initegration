variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "The EC2 instance type to use for the deployment"
  type        = string
  default     = "t2.micro"
}

variable "sg_name" {
  description = "The name of the security group to create"
  type        = string
  default     = "my_security_group"
}

variable "ingress_cidr" {
  description = "The CIDR block for ingress traffic"
  type        = string
  default     = "0.0.0.0/0"
}

variable "from_port" {
  description = "The starting port for ingress traffic"
  type        = number
  default     = 22
}

variable "to_port" {
  description = "The ending port for ingress traffic"
  type        = number
  default     = 22
}

variable "egress_cidr" {
  description = "The CIDR block for egress traffic"
  type        = string
  default     = "0.0.0.0/0"
}

variable "instance_profile_name" {
  description = "The name of the IAM instance profile to create"
  type        = string
  default     = "my_instance_profile"
}