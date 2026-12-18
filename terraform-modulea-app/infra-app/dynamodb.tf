resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name         = "${var.env}-dynamodb"
  billing_mode = "PAY-PER-REQUEST" # here two value can come ["PROVISIONED","PAY-PER-REQUEST"] here first one mean it active all time and second mean as you use you will  pay 
  hash_key     = "LOCKID"


  attribute {
    name = "LOCKID"
    type = "S" # s mean string
  }

  tags = {
    Name = "tws-junoon-state-table"
  }

}