
resource "aws_instance" "myec2" {
  count                  = 2
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone      = local.availability_zones[count.index]
}

resource "aws_instance" "myec2-2" {
  ami                    = var.ami2
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
}
resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.mysg1.id]
  tags                   = var.tags
}
resource "aws_security_group" "mysg1" {
  vpc_id      = "vpc-077f9748fa0ced295"
  name        = "my-security-group-22"
  description = "My security group"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


data "aws_ami" "myami" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]

  }


}
data "aws_security_group" "mysecuritygroup" {
  filter {
    name   = "group-name"
    values = ["my-security-group"]
  }
}






