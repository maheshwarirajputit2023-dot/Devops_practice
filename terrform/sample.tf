# terraform{
#     backend "s3" {
#   bucket = "terraform-state-maheshwari"
#   key    = "terraform-tfstate"
#   region = "ap-south-1" 
#   }
# }
# provider "aws" {
#   region = var.region
# }
# resource "aws_instance" "myec2" {
#   ami = var.ami
#   instance_type = var.type
#   key_name = var.key_name
#   vpc_security_group_ids = var.vpc_security_group_ids
#   subnet_id              = var.subnet
#   tags = var.tags
# }
# variable "type" {
#   type = string
#   description = "type of instance to be created"
#   default = "t3.micro"
# }
# variable "region"{
#   type        = string
#   description = "Region where the instance will be created"
#   default     = "ap-south-1" 
# }
# variable "key_name"{
#   type        = string
#   description = "Name of the key pair to be used for the instance"
#   default     = "maheshwari_key"
# }
# variable "ami"{
#   type        = string
#   description = "AMI ID to be used for the instance"
#   default     = "ami-0fc046003f946a104"
# }
# variable "vpc_security_group_ids"{
#   type = list(string)
#   description = "List of security group IDs to associate with the instance"
#   default = ["sg-0e185e259bbfa932e"] 
# }
# variable "subnet" {
#   type        = string
#   description = "Subnet ID where EC2 will be created"
#   default     = "subnet-0ea61c695948a4f2e"
# }
# variable "tags"{
#   type        = map(string)
#   description = "Tags to be applied to the instance"
#   default = {
#     Name = "myec2instance"
#     name = "maheshwari"
#     department = "IT"
#     project = "mars"
#   }
# }

# output "instance_id" {
#   value       = aws_instance.myec2.id
#   description = "the ID of the created EC2 instance"
# }
# output "instance_public_ip" {
#   value       = aws_instance.myec2.public_ip
#   description = "the  public ip address of the created EC2 instance"
# }
