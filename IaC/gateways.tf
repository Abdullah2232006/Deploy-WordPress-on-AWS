# Configure Internet Gateway for the VPC
resource "aws_internet_gateway" "customIGW01" {
  vpc_id = aws_vpc.customVPC01.id
  tags = {
    Name = "customIGW01"
  }
}

/*
# Comment out elastic ip and nat gateway to elminiate extra costs

# Configure Elastic IP for the NGW
resource "aws_eip" "NGWEIP" {
  domain = "vpc"
  tags = {
    Name = "NGWEIP"
  }
}


# Configure the NGW
resource "aws_nat_gateway" "customNGW01" {
  allocation_id = aws_eip.NGWEIP.id
  subnet_id     = aws_subnet.customPublicSubnet01.id

  depends_on = [
    aws_internet_gateway.customIGW01
  ]

  tags = {
    Name = "customNGW01"
  }
}

*/