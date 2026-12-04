terraform{
  bucket = "terraform-state-maheshwari"
  key    = "terraform-tfstate"
  region = "ap-south-1"
}


provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "myec2" {
  ami = "ami-0fc046003f946a104"
  instance_type = "t3.micro"
  key_name = "maheshwari_key.pem"
  vpc_security_group_ids = ["sg-0e185e259bbfa932e"]
  tags = {
    Name = "myec2instance"
    name = "maheshwari"
    department = "IT"
    project = "mars"
  }
}


variable name {
  type        = string
  default     = "Type of instance"
  description = "description"
}
variable "region"{
  type        = string
  default     = "Type of instance"
  description = "description"
}
variable "key_name"{
  type        = string
  default     = "Type of instance"
  description = "description"
}
variable "ami"{
  type        = string
  default     = "Type of instance"
  description = "description"
}
variable "vpc_security_group_ids"{
  type        = string
  default     = "Type of instance"
  description = "description"
}
variable "tags"{
  type        = string
  description = "description"
  default = {
    Name = 
    name = "maheshwari"
    department = "IT"
    project = "mars"
  }
}

output "instance_id" {
  value       = aws_instance.myec2.id
 // sensitive   = true
  description = "description"
  //depends_on  = []
}
output "instance_public_id" {
  value       = ""
  sensitive   = true
  description = "description"
  depends_on  = []
}
