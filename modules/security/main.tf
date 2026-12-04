##Crea el recurso Security Group, destino el ALB
resource "aws_security_group" "alb" {
  name        = "na-u3-c50-a02-sg-alb"
  description = "Security Group para el Application Load Balancer"
  vpc_id      = var.vpc_id


  ##Crea la regla de ingreso que permite el trafico HTTP en puerto 80 en el ALB
  ingress {
    description = "HTTP desde Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ##La regla inversa, hacia el exterior.
  egress {
    description = "Trafico hacia las instancias EC2"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "na-u3-c50-a02-sg-alb"
    Proyecto  = "NexoAndes"
    Fase      = "U3"
    Alumno    = "a02"
    Curso     = "c50"
    Proveedor = "AWS"
  }
}


## Security Group destinado a las instancias EC2
resource "aws_security_group" "ec2" {
  name        = "na-u3-c50-a02-sg-ec2"
  description = "Security Group para las instancias EC2"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Permite trafico HTTP solo desde el ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

    egress {
    description = "HTTPS hacia servicios AWS y repositoriosi de ubuntu"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "na-u2-c50-a02-sg-ec2"
    Proyecto  = "NexoAndes"
    Fase      = "U3"
    Alumno    = "a02"
    Curso     = "c50"
    Proveedor = "AWS"
  }
}

