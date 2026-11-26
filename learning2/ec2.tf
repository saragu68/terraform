resource "aws_instance" "mongodb" {
  instance_type          = var.instance_type
  ami                    = var.ami_id
  vpc_security_group_ids = [aws_security_group.mongodb.id]
  tags = var.ec2_tags
  
}
resource "aws_security_group" "mongodb" {
  name        = "mongodbSG"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = var.from_port
    cidr_blocks = var.cidr
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.from_port
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "MongoDb"
  }
}


