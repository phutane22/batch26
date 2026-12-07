output "instance_id" {
  value       = aws_instance.myec2[0].id
  description = "The ID of the instance"
}
output "instance_public_ip" {
  value       = aws_instance.myec2[0].public_ip
  description = "The public IP address of the instance"
}
