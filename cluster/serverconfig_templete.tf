resource "aws_launch_template" "eks_launch_template" {
  name_prefix   = "eks-launch-template-"
  instance_type = "c7i.flex-large"
  key_name      = "Umesh_Hyd_KP_1"

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.security_group_id]
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_launch_template" "node_launch_template" {
  name_prefix   = "eks-launch-template-"
  instance_type = "t3.micro"
  key_name      = "Umesh_Hyd_KP_1"

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.security_group_id]
  }

  lifecycle {
    create_before_destroy = true
  }
}