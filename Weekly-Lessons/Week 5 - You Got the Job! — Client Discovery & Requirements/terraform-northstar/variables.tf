variable "aws_region" {
  type = string
  default = "us-east-1"
}
variable "project_name" {
  type = string
  default = "northstar-lab"
}
variable "instance_type" {
  type = string
  default = "t3.micro"
}
variable "bucket_name" {
  type = string
  description = "Globally unique S3 bucket name."
}
variable "vpc_cidr" {
  type = string
  default = "10.50.0.0/16"
}
