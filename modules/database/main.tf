# RDS Subnet group and RDS instance

resource "aws_db_subnet_group" "db_subnets" {
  name       = "${var.name}-db-subnet-group"
  subnet_ids = var.subnet_ids

  tags = merge({"Name" = "${var.name}-db-subnets"}, var.tags)
}

resource "aws_db_instance" "rds" {
  identifier              = "${var.name}-rds"
  allocated_storage       = var.allocated_storage
  engine                  = var.engine
  engine_version          = var.engine_version
  instance_class          = var.instance_class
  db_subnet_group_name    = aws_db_subnet_group.db_subnets.name
  vpc_security_group_ids  = var.vpc_security_group_ids

  #name                    = var.db_name
  username                = var.db_username
  password                = var.db_password

  skip_final_snapshot     = var.skip_final_snapshot
  publicly_accessible     = var.publicly_accessible
  multi_az                = var.multi_az

  tags = merge({"Name" = "${var.name}-rds"}, var.tags)
}
