# Allow all Ingress and Egress traffic in public subnet
resource "aws_security_group" "publicInstance" {
  name   = "publicInstance"
  vpc_id = aws_vpc.customVPC01.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

/*

# Allow ssh, icmp Ingress traffic from public subnet in private subnet
# Allow all Egress traffic in private subnet
resource "aws_security_group" "privateInstance" {
  name   = "privateInstance"
  vpc_id = aws_vpc.customVPC01.id

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    # Allow the traffic only when it comes from an elastic network interface associated with the public-subnet security group.
    # Usually, that is your EC2 instance in the public subnet.
    security_groups = [aws_security_group.publicInstance.id]
  }

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    security_groups = [aws_security_group.publicInstance.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

*/