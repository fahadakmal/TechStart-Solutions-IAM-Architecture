
resource "aws_instance" "app_server" {
  ami           = var.ec2_configuration.ami_id
  instance_type = var.ec2_configuration.instance_type
  iam_instance_profile = aws_iam_instance_profile.ec2_instance_profile[0].name

  tags = merge(local.common_tags, {
    ServiceType = "EC2"
    Purpose     = "Application-Server"
  })
}
