resource "aws_vpc" "customVPC01" {
  cidr_block = "20.20.0.0/16"
  tags = {
    Name        = "customVPC01"
    Description = "A custom vpc where I will create 2 subnets (public and private) with IGW, NGW, EC2 instances"
  }
}