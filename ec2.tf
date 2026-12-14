#  key pair (login)

resource "aws_key_pair" "deployer" {
  key_name   = "terr-key"
  public_key = file("terra-key-ec2.pub")
}

# vpc &  security group

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "aloow tls ibound traffic and all outbound traffic "
  vpc_id      = aws_default_vpc.default.id #interpolation


  #  inbound rules

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "http open"

  }
  # outbound rules
  egress {
    from_port  = 0
    to_port    = 0
    protocol   = "-1" # semeantically equivalent too all ports
    cidr_block = ["0.0.0.0/0"]
  }
  tags = {
    Name = "allow_tls"
  }

}

# ec2 instance

resource "aws_instance" "my_instance" {
  for_each=tomap({
       TWS-Junoon-automate-micro="t2.micro"
       TWS-Junoon-automate-medium="t2.medium"
  }) #meta argument  # for_each create the no of instance as the no of argument
  #count=2  # this will create the instance of that no of count . count is meat argument
  depends_on = [aws_security_group.my_security_group] # this tell on which block this depends
  key_name        = aws_key_pair.deployer.key_name
  security_groups = [aws_default_vpc.default.name]
  instance_type   = "t2.micro" ## i can use a variable which is create in anthor file for eg:- var.ec2_instance_type
  ## in instance_type if we are usimg for_each then the instance_type = each.value
  ami             = var.ec2_ami_id           #  ubuntu ami id
  user_data       = file("install_nginx.sh") #user_data is for read file and install the other application on ec2  . user_data is run one the ec2 instance is createe then after that it woont run


  root_block_device {
    volume_size = var.env == "prd" ? 20 : var.ec2_default_root_storage_size
    volume_type = "gp3"
  }

  tag = {
    name = "vpc made by ganesh"
  }

}
