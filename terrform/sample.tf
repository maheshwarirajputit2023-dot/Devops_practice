resource "aws_instance" "myec2" {
  count = 1
  ami = var.ami
  instance_type = var.type
  key_name = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  subnet_id              = var.subnet
  tags = var.tags
  availability_zone = local.availability_zones
}


resource "aws_instance" "myec2-2" {
  ami = var.ami2
  instance_type = var.type
  key_name = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  subnet_id              = var.subnet
  tags = var.tags
}

resource "aws_instance" "myec2-3" {
  ami = data.aws_ami.myami.id
  instance_type = var.type
  key_name = var.key_name
  vpc_security_group_ids = [data.aws_security_group.mysecuritygroup.id]
  subnet_id              = var.subnet
  tags = var.tags
}


data "aws_ami" "myami" {
    most_recent = true
    owners = ["self"]
    filter {
        name = "name"
        values = ["Ubuntu*"]
    }
}

data "aws_security_group" "mysecuritygroup" {
    filter {
        name = "group_name"
        values = ["my_security_group"]
    }
}