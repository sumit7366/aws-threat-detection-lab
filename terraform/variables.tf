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
