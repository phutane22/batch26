terraform {
  backend "s3" {
    bucket = "state-12345"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}