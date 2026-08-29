resource "aws_ebs_volume" "data" {
  availability_zone = var.availability_zone
  size              = var.size
  type              = var.volume_type

  tags = {
    Name = "${var.environment}-data-volume"
  }
}

resource "aws_volume_attachment" "data" {
  device_name = var.device_name
  volume_id   = aws_ebs_volume.data.id
  instance_id = aws_instance.web.id
}