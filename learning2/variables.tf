variable "ami_id" {
  type        = string
  default     = "ami-0aacbf72109c53c0c"
  description = "AMI ID for the EC2 instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance type"
}

variable "ec2_tags" {
  type = map(any)
  default = {
    Name        = "roboshop-mongodb"
    Environment = "dev"
    "terraform" = true
    "project"   = "roboshop"
    "component" = "mongodb"

  }
}
variable "cidr" {
  type    = list(any)
  default = ["0.0.0.0/0"]
}

variable "from_port" {
  type    = number
  default = 0
}



