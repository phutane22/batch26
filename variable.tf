variable "instance_type" {
  type        = string
  description = "type of instance to be created"
  default     = "t3.micro"

}
variable "region" {
  type        = string
  description = "region of the instance"
  default     = "ap-south-1"
}
variable "key_name" {
  type        = string
  description = "key name of the instance"
  default     = "mumbai"
}
variable "ami" {
  type        = string
  description = "ami of the instance"
  default     = "ami-0cd977c8141478382"
}
variable "ami2" {
  type        = string
  description = "ami of the instance"
  default     = "ami-0cd977c8141478382"
}
variable "vpc_security_group_ids" {
  type        = list(string)
  description = "security group ids for the instance"
  default     = ["sg-0f12b731f929bacd5"]
}
variable "tags" {
  type        = map(string)
  description = "tags for the instance"
  default = {
    Name       = "myec2instance"
    Name       = "sanika"
    department = "IT"
    project    = "mars"


  }
}