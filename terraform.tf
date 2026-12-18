terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.91.0"
    }
  }

  backend "s3" { # this  is old version useing s3 bucket and dynamo db
    bucket         = "tws-junoon-state-bucket"
    key            = "terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "tws-junoon-state-table"
  }

  # backend is keyword is used to configure where terraform stores its state  file 

  #  backend "s3" {
  #  bucket       = "tws-junoon-state-bucket"
  #  key          = "terraform.tfstate"
  #  region       = "us-east-2"
  #  encrypt      = true
  #  use_lockfile = true


  ## output on s3 bucket be like 
  # terraform.tfstate and terraform.tfstate.tflock  and this tflock file exits while a  terraform operation holds the lock . it is normally removed when the  operation compeleted




  #}
}



