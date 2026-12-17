variable "type" {
  type        = string
  description = "type of instance to be created"
  default     = "t3.micro"
}
variable "region" {
  type        = string
  description = "Region where the instance will be created"
  default     = "ap-south-1"
}
variable "key_name" {
  type        = string
  description = "Name of the key pair to be used for the instance"
  default     = "maheshwari_key"
}
variable "ami" {
  type        = string
  description = "AMI ID to be used for the instance"
  default     = "ami-0fc046003f946a104"
}

variable "ami2" {
  type        = string
  description = "AMI ID to be used for the instance"
  default     = "ami-02254f23edf01d2b6"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "List of security group IDs to associate with the instance"
  default     = ["sg-0e185e259bbfa932e"]
}
variable "subnet" {
  type        = string
  description = "Subnet ID where EC2 will be created"
  default     = "subnet-0ea61c695948a4f2e"
}
variable "tags" {
  type        = map(string)
  description = "Tags to be applied to the instance"
  default = {
    Name       = "myec2instance"
    name       = "maheshwari"
    department = "IT"
    project    = "mars"
  }
}

