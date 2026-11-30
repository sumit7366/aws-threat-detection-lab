variable "aws_region" {
  description = "AWS region where the threat detection lab resources are created"
  type        = string
  default     = "us-west-2"
}

variable "ec2_ami" {
  description = "AMI ID used for the target EC2 instance"
  type        = string
  default     = "ami-08bfb3ff75119bd97"
}

variable "ssh_key_name" {
  description = "Name of an existing EC2 key pair"
  type        = string
  default     = "my-keypair"
}

variable "allowed_ssh_cidr" {
  description = "CIDR range allowed to connect to the lab EC2 instance"
  type        = string
  default     = "0.0.0.0/0"

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0))
    error_message = "allowed_ssh_cidr must be a valid IPv4 CIDR block."
  }
}
