resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "my-db-subnet-group"
  subnet_ids = [aws_subnet.private.id]

  tags = {
    Name = "DB Subnet Group"
  }
}

resource "aws_db_instance" "db" {
  identifier              = "mydb"
  allocated_storage       = 20
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  db_name                 = "mydatabase"                           
  username                = "admin"
  password                = "StrongPassword123!"
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name  
  vpc_security_group_ids  = [aws_security_group.db_sg.id]
  skip_final_snapshot     = true
  publicly_accessible     = false
}

echo .terraform/ > .gitignore
echo *.tfstate >> .gitignore
echo *.tfstate.* >> .gitignore
echo crash.log >> .gitignore
echo *.backup >> .gitignore
echo terraform.tfvars >> .gitignore
echo .terraform.lock.hcl >> .gitignore
