resource "aws_instance" "app_a" {
  ami = data.aws_ssm_parameter.al2023.value
  instance_type = var.instance_type
  subnet_id = aws_subnet.app_a.id
  vpc_security_group_ids = [aws_security_group.app.id]
  associate_public_ip_address = false
  iam_instance_profile = aws_iam_instance_profile.ec2.name
  user_data = file("${path.module}/user_data.sh")
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    encrypted = true
    volume_type = "gp3"
  }
  depends_on = [aws_route_table_association.app_a, aws_iam_role_policy_attachment.ssm]
  tags = { Name = "${var.project_name}-app-a" }
}

resource "aws_instance" "app_b" {
  ami = data.aws_ssm_parameter.al2023.value
  instance_type = var.instance_type
  subnet_id = aws_subnet.app_b.id
  vpc_security_group_ids = [aws_security_group.app.id]
  associate_public_ip_address = false
  iam_instance_profile = aws_iam_instance_profile.ec2.name
  user_data = file("${path.module}/user_data.sh")
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    encrypted = true
    volume_type = "gp3"
  }
  depends_on = [aws_route_table_association.app_b, aws_iam_role_policy_attachment.ssm]
  tags = { Name = "${var.project_name}-app-b" }
}
