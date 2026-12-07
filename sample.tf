
resource "aws_instance" "myec2" {
  count = 2
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone      = local.availability_zones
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
  vpc_security_group_ids = data.aws_mysecurity_group.mysecuritygroup.id
  tags                   = var.tags
}

data "aws_ami" "myami" {
  most_recent = true
  owners      = ["self"]
  filter {
    name   = "name"
    values = ["my-custom-ami"]
  }
  
}
data"aws_mysecurity_group" "mysecuritygroup" {
  filter {
    name   = "group-name"
    values = ["my-security-group"]
  }
}






