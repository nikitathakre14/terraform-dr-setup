resource "aws_db_instance" "db" {
  identifier = "mydb"
  engine     = "mysql"
  instance_class = "db.t3.micro"

  allocated_storage = 20

  username = "admin"
  password = "Password123!"

  multi_az = false

  backup_retention_period = 1
  backup_window           = "03:00-04:00"

  skip_final_snapshot = true
}

