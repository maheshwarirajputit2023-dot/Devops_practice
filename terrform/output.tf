output "instance_id" {
  value       = aws_instance.myec2[0].id
  description = "the ID of the created EC2 instance"
}
output "instance_public_ip" {
  value       = aws_instance.myec2[0].public_ip
  description = "the  public ip address of the created EC2 instance"
}
