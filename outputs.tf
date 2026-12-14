## output is use for displaying value on terminal


output "ec2_public_ip" {
  value = aws_instance.my_instancep[*].public_ip # in this we use * because we are creating multiple instance 
}

output "ec3_publi_dns" {
  value = aws_instance.my_instance[*].public_dns
}

output "ec2_private_dns" {
  value = aws_instance.my_instance.private_dns # this is use when there is single instance 

}
