resource "aws_db_subnet_group" "db_subnet_group" {
  name = "db-subnet-group"

  subnet_ids = [
    aws_subnet.private_subnet.id,
    aws_subnet.public_subnet_2.id
  ]

  tags = {
    Name = "DB-Subnet-Group"
  }
}
resource "aws_db_instance" "mysql_db" {
  identifier             = "mysql-db"
  allocated_storage      = 20
  storage_type           = "gp2"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "admin"
  password               = "Password123"
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  skip_final_snapshot    = true
  publicly_accessible    = false

  tags = {
    Name = "MySQL-RDS"
  }
}