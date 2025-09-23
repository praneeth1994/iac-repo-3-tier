data "template_file" "app_user_data" {
  template = <<-EOF
              #!/bin/bash
              yum update -y
              # Simple app placeholder: run a small HTTP server on 8080
              cat > /usr/bin/simple-app <<'SH'
              #!/bin/bash
              while true; do echo -e "HTTP/1.1 200 OK\\n\\nApp tier ${var.name}" | nc -l -p 8080 -q 1; done
              SH
              chmod +x /usr/bin/simple-app
              nohup /usr/bin/simple-app &
              EOF
}

resource "aws_launch_template" "app_lt" {
  name_prefix   = "${var.name}-app-lt-"
  image_id      = var.image_id
  instance_type = var.instance_type

  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  user_data = base64encode(data.template_file.app_user_data.rendered)

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = var.security_group_ids
  }

  tag_specifications {
    resource_type = "instance"
    tags          = merge(var.tags, { Name = "${var.name}-app" })
  }
}

resource "aws_autoscaling_group" "app_asg" {
  name             = "${var.name}-app-asg"
  max_size         = var.max_size
  min_size         = var.min_size
  desired_capacity = var.desired_capacity

  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }

  vpc_zone_identifier = var.subnet_ids
  health_check_type   = "EC2"

  tag {
    key                 = "Name"
    value               = "${var.name}-app-asg"
    propagate_at_launch = true
  }
}
