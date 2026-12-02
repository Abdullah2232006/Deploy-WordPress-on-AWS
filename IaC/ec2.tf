# Variables
variable "keyPairName" {
  type    = string
  default = "firstKeyPair"
}

variable "ami" {
  type    = string
  default = "ami-060423653522ff830"
}


# Public EC2 Instance
resource "aws_instance" "publicEC2" {
  ami                         = var.ami
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.customPublicSubnet01.id
  key_name                    = var.keyPairName
  vpc_security_group_ids      = [aws_security_group.publicInstance.id]
  associate_public_ip_address = true

  user_data                   = file("${path.module}/wordpress_userdata.sh")
  user_data_replace_on_change = true

  tags = {
    Name = "publicEC2"
  }
}

# Display useful info after terraform apply
output "publicInstanceIP" {
  value = aws_instance.publicEC2.public_ip
}

/*
# Comment out private EC2

resource "aws_instance" "privateEC2" {
  ami                         = var.ami
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.customPrivateSubnet01.id
  key_name                    = var.keyPairName
  vpc_security_group_ids      = [aws_security_group.privateInstance.id]
  associate_public_ip_address = false

  tags = {
    Name = "privateEC2"
  }
}

output "privateInstanceIP" {
  value = aws_instance.privateEC2.private_ip
}

*/