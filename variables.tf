
## this is use for foor creating variable so we can chnage the the vaule i other files through this 

## the name of lock type is on own name not predefine

variable "ec2_instance_type" {
  default = "t2.micro"
  type    = string
}

variable "ec2_default_root_storage_size" {
  default = 10
  type    = number
}


variable "ec2_ami_id" {
  default = "ami-0cb918829hhachj93bu"
  type    = string
}


variable "env" {
  default = "dev"
  type    = string
}


local{
  region= "us-east-2"
  name="tws-eks-cluster"
}
