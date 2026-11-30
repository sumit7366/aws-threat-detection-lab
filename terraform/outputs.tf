output "ec2_instance_id" {
  description = "EC2 instance ID of the threat target"
  value = aws_instance.threat_target.id
}

output "ec2_public_ip" {
  description = "Public IPv4 address of the threat target instance"
  value = aws_instance.threat_target.public_ip
}
