## output is use for displaying value on terminal

 ## this  is use fot count
output "ec2_public_ip" {
  value = aws_instance.my_instancep[*].public_ip # in this we use * because we are creating multiple instance 
}

output "ec3_publi_dns" {
  value = aws_instance.my_instance[*].public_dns
}

output "ec2_private_dns" {
  value = aws_instance.my_instance.private_dns # this is use when there is single instance 

}


 # the above  part is not use for display  when we are using for_each loop

 output ec2_public_ip {
   value = {
     for key in aws_instance.my_instance : key.public_ip
   }
 }
 

