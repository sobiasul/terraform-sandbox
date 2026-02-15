# S3 bucket
resource "aws_s3_bucket" "sandbox_bucket" {
  bucket = var.bucket_name

  tags = {
    Environment = "Sandbox"
    Owner       = "Sobia"
  }
}

# EC2 instance
resource "aws_instance" "sandbox_ec2" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = var.key_name
  security_groups = var.security_group_ids
  subnet_id       = var.subnet_id

  tags = {
    Name        = "Terraform-Sandbox-EC2"
    Environment = "Sandbox"
  }
}
