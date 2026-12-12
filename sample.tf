
resource "aws_instance" "myec2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = ["sg-029849ac2e0d0b158"]
  tags                   = var.tags
  subnet_id              = "subnet-039c2f6d11b72530c"
}

resource "aws_instance" "myec2-2" {
  ami                    = var.ami2
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = ["sg-0f12b731f929bacd5"]
  subnet_id              = "subnet-039c2f6d11b72530c"
  tags                   = var.tags

}


resource "aws_security_group" "mysg1" {
  vpc_id      = data.aws_vpc.old_vpc.id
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


data "aws_vpc" "old_vpc" {
  id = "vpc-077f9748fa0ced295"
}



