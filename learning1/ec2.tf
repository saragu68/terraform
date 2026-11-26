/*resource "aws_instance" "web" {
  instance_type          = "t3.micro"
  ami                    = "ami-0aacbf72109c53c0c"
  vpc_security_group_ids = [aws_security_group.web.id]

  tags = {
    Name = "roboshop-web"
  }
}*/
resource "aws_security_group" "web" {
  name        = "web"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop-web"
  }
}


