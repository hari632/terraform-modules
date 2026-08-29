module "dev_infrastructure" {
  source = "../module"

  ami               = data.aws_ami.ubuntu.id
  instance_type     = var.instance_type
  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  availability_zone = var.availability_zone
  size              = var.size
  volume_type       = var.volume_type
  device_name       = var.device_name
  key_name          = var.key_name
  environment       = "dev"
}
resource "aws_s3_bucket" "workspace_bucket" {
  bucket = "hari-workspace-${terraform.workspace}"

  tags = {
    Name        = "workspace-${terraform.workspace}"
    Environment = terraform.workspace
  }
}