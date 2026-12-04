# Data no establece una AMI, solo consulta por disponibilidad
# de acuerdo con criterios establecidos en la configuración.

# Consulta la AMI oficial de Ubuntu Server 24.04 LTS
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_launch_template" "main" {
  name                   = "na-u3-c50-a02-lt"
  image_id               = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [var.ec2_security_group_id]


  user_data = base64gzip(
    templatefile("${path.module}/../../scripts/user_data_u3.sh.tpl", {
      portal_config_b64 = var.portal_config_b64
    })
  )


  tags = {
    Name      = "na-u3-c50-a02-lt"
    Proyecto  = "NexoAndes"
    Fase      = "U3"
    Alumno    = "a02"
    Curso     = "c50"
    Proveedor = "AWS"
  }


  tag_specifications {
    resource_type = "instance"

    tags = {
      Name      = "na-u3-c50-a02-ec2"
      Proyecto  = "NexoAndes"
      Fase      = "U3"
      Alumno    = "a02"
      Curso     = "c50"
      Proveedor = "AWS"
    }
  }
}

# Nombre y capacidad del Auto Scaling Group
resource "aws_autoscaling_group" "main" {
  name             = var.portal_asg_name 
  min_size         = 2
  max_size         = 4
  desired_capacity = 2

  # Subnets en las que se desplegará el ASG
  vpc_zone_identifier = [
    var.subnet_a_id,
    var.subnet_b_id
  ]

  # Utiliza el Launch Template
  launch_template {
    id      = aws_launch_template.main.id
    version = aws_launch_template.main.latest_version
  }


  # Registra las instancias automáticamente en el Target Group
  target_group_arns = [var.target_group_arn]

  health_check_type         = "ELB"
  health_check_grace_period = 180

  # Tags del ASG
  tag {
    key                 = "Name"
    value               = "na-u3-c50-a02-ec2"
    propagate_at_launch = true
  }

  tag {
    key                 = "Proyecto"
    value               = "NexoAndes"
    propagate_at_launch = true
  }

  tag {
    key                 = "Fase"
    value               = "U3"
    propagate_at_launch = true
  }

  tag {
    key                 = "Alumno"
    value               = "a02"
    propagate_at_launch = true
  }

  tag {
    key                 = "Curso"
    value               = "c50"
    propagate_at_launch = true
  }

  tag {
    key                 = "Proveedor"
    value               = "AWS"
    propagate_at_launch = true
  }
}
