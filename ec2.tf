#  key pair (login)
  
  resource aws_key_pair deployer{
    key_name= "terr-key"
    public_key=file("terra-key-ec2.pub")
}

# vpc &  security group
  
  resource aws_default_vpc default {
  
}

   resource "aws_security_group" "allow_tls"{
   name="allow_tls"
   description="aloow tls ibound traffic and all outbound traffic "
   vpc_id=aws_default_vpc.default.id #interpolation


   #  inbound rules
  
   ingress{
    from_port=22
    to_port= 22
    protocol= "tcp"
    cidr_blocks=["0.0.0.0/0"]
    description="SSH open"
}
   ingress{
    from_port=80
    to_port=80
    protocol="tcp"
    cidr_blocks=["0.0.0.0/0"]
    description="http open"

}
   # outbound rules
   egress{
    from_port=0
    to_port=0
    protocol="-1" # semeantically equivalent too all ports
    cidr_block=["0.0.0.0/0"]
}
   tags={
     Name="allow_tls"
}

   }

# ec2 instance

resource aws_instance my_instance{
  key_name= aws_key_pair.deployer.key_name
  security_groups=[aws_default_vpc.default.name]
  instance_type="t2.micro"
  ami="ami-0cb91c7de36eed2cb"  #  ubuntu ami id

  root_block_device{
   volume_size=15
   volume_type="gp3"
}

  tag ={
    name="vpc made by ganesh"
}

}
