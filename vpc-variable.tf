variable "vpc-cidr" {
    default = "10.0.0.0/16"
}
variable "public-subnet-cidr" {
    default = "10.0.1.0/24"
    description = "CIDR block for the public subnet"
}
variable "private-subnet-cidr" {
    default = "10.0.2.0/24"
    description = "CIDR block for the private subnet"
}
variable "availability_zones" {
    type = list(string)
    default = ["ap-south-1a", "ap-south-1b"]
}
variable "project" {
    default = "mars"
}