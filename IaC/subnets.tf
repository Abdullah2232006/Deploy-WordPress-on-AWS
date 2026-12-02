resource "aws_subnet" "customPublicSubnet01" {
  vpc_id                  = aws_vpc.customVPC01.id
  cidr_block              = "20.20.20.0/24"
  availability_zone       = "eu-north-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "customPublicSubnet01"
  }
}

/*

resource "aws_subnet" "customPrivateSubnet01" {
  vpc_id            = aws_vpc.customVPC01.id
  cidr_block        = "20.20.40.0/24"
  availability_zone = "eu-north-1a"

  tags = {
    Name = "customPrivateSubnet01"
  }
}

*/