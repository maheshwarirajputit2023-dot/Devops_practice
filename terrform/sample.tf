resource "aws_instance" "myec2" {
  count                  = 1
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.mysg2.id]
  subnet_id              = var.subnet
  tags                   = var.tags
  availability_zone      = local.availability_zones
  depends_on             = [aws_security_group.mysg2]
}

resource "aws_instance" "myec2-2" {
  ami                    = var.ami2
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  subnet_id              = var.subnet
  tags                   = var.tags
}

resource "aws_security_group" "mysg2" {
  vpc_id      = "vpc-04ebb31c30751a14c"
  name        = "my_security_group"
  description = "my_security_group"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.mysg2.id]
  subnet_id              = var.subnet
  tags                   = var.tags
}

data "aws_ami" "myami" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

