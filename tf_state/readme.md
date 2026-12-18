![alt text](image.png)

 we cant put are .tfstate file on github and how to  maintain the state in .tfstate file
 1) see if one user change some configurationn in tfstate file 
 2) then other  use is not knowing as there is not update tfstate file 
 3) so we store  are .tfstate file  on aws s3 bucket and connect are bucket to dynamo db 
 4) why  dynam db and s3 bucket 
 5) explaination is the s3 bucket can acess by all developer and if some is working on the tfstate a dyamic lock id  is genereate in dynamo db and till the lock id  is there no developer can use 
