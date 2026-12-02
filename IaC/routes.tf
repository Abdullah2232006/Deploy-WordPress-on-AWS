# Route table for public subnet to reach internet using IGW
resource "aws_route_table" "customPublicRouteTable01" {
  vpc_id = aws_vpc.customVPC01.id
  tags = {
    Name = "customPublicRouteTable01"
  }
}


resource "aws_route" "publicSubnetToIGW" {
  route_table_id         = aws_route_table.customPublicRouteTable01.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.customIGW01.id
}


resource "aws_route_table_association" "publicRoute" {
  route_table_id = aws_route_table.customPublicRouteTable01.id
  subnet_id      = aws_subnet.customPublicSubnet01.id
}

/*
# Comment out private subnet routing because nat gateway was eleminated

# Route table for private subnet to reach internet using NGW then IGW
resource "aws_route_table" "customPrivateRouteTable01" {
  vpc_id = aws_vpc.customVPC01.id
  tags = {
    Name = "customPrivateRouteTable01"
  }
}


resource "aws_route" "privateSubnetToNGW" {
  route_table_id         = aws_route_table.customPrivateRouteTable01.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.customNGW01.id
}


resource "aws_route_table_association" "privateRoute" {
  route_table_id = aws_route_table.customPrivateRouteTable01.id
  subnet_id      = aws_subnet.customPrivateSubnet01.id
}

*/