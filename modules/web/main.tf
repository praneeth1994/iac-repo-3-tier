# Web layer: launch template, template for user data, and autoscaling group



resource "aws_launch_template" "web_lt" {
  name_prefix   = "${var.name}-web-lt"
  image_id      = var.image_id
  instance_type = var.instance_type_web

  iam_instance_profile { name = var.iam_instance_profile_name }

  key_name = var.key_pair_name != "" ? var.key_pair_name : null



  network_interfaces {
    associate_public_ip_address = true
    security_groups             = var.security_group_ids
  }

  tag_specifications {
    resource_type = "instance"
    tags = merge({"Name" = "${var.name}-web"}, var.tags)
  }
}

resource "aws_autoscaling_group" "web_asg" {
  name                      = "${var.name}-web-asg"
  max_size                  = var.desired_capacity_web
  min_size                  = var.min_size_web
  desired_capacity          = var.desired_capacity_web

  launch_template {
    id      = aws_launch_template.web_lt.id
    version = "$Latest"
  }

  vpc_zone_identifier = var.subnet_ids
  target_group_arns   = var.target_group_arns
  health_check_type   = var.health_check_type

  tag {
    key                 = "Name"
    value               = "${var.name}-web-asg"
    propagate_at_launch = true
  }
}
