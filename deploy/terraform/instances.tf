resource "aws_security_group" "rds" {
  name        = "db-rds-${terraform.workspace}"
  description = "Security group for RDS Postgres"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Postgres"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_subnet_group" "db" {
  name       = "corecheck-${terraform.workspace}"
  subnet_ids = data.aws_subnets.example.ids

  tags = {
    Name = "corecheck-${terraform.workspace}"
  }
}

<<<<<<< HEAD
resource "aws_volume_attachment" "db" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.db.id
  instance_id = aws_instance.db.id

  # Provision the DB instance using Ansible. Define instance provisioners here, instead of on
  # the insance, so the EBS volume is guaranteed to be attached.

  # This is a check to ensure SSH comes up before we run the local exec.
  provisioner "remote-exec" {
    inline = ["echo 'Hello World'"]

    connection {
      type = "ssh"
      host = aws_eip.lb.public_ip
      user = "ubuntu"
      private_key = file(var.ssh_private_key_file)
    }
  }

  provisioner "local-exec" {
    command = "echo \"db ansible_host=${aws_eip.lb.public_ip} ansible_ssh_user=ubuntu\" > hosts.ini"
    working_dir = "../ansible"
  }

  provisioner "local-exec" {
    # db_password is a sensitive variable, so output log will be hidden. Flip that value to
    # troubleshoot locally.
    command = "docker compose run --remove-orphans --rm -e DB_USER=${var.db_user} -e DB_PASSWORD=${var.db_password} -v ${var.ssh_private_key_file}:/ssh-key -w /app/deploy/ansible util bash -c \"ansible-playbook playbooks/*.yml --private-key /ssh-key --ssh-common-args '-o IdentitiesOnly=yes'\""
    working_dir = local.project_root_path
  }

  # Try to avoid error when instance needs to get replaced on dev.
  stop_instance_before_detaching = true
=======
resource "aws_db_instance" "db" {
  identifier             = "corecheck-${terraform.workspace}"
  engine                 = "postgres"
  instance_class         = "db.t4g.small"
  allocated_storage      = 20
  max_allocated_storage  = 100
  storage_type           = "gp3"
  storage_encrypted      = true
  publicly_accessible    = true
  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  db_name  = var.db_database
  username = var.db_user
  password = var.db_password
  port     = 5432

  backup_retention_period = 7
  copy_tags_to_snapshot   = true
  deletion_protection     = true
  skip_final_snapshot     = true
  apply_immediately       = true

  tags = {
    Name = "corecheck-${terraform.workspace}"
  }
>>>>>>> origin/master
}
