terraform {
  backend "s3" {
    bucket = "terraform-state-maheshwari"
    key    = "terraform-tfstate"
    region = "ap-south-1"
  }
}