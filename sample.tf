provider "aws" {
  region     = "ap-south-1"
  access_key = " "
  secret_key = " "

}
resource "aws_instance" "myec2" {
    ami = "ami-0cd977c8141478382"
    instance_type = "t3.micro"
    key_name = "mumbai-key"
    vpc_security_group_ids =["sg-0f12b731f929bacd5"]
    tags = { 
        Name = "myec2instance"
        name = "sanika"
        department = "IT"
        project = "mars"
        

    }

}
