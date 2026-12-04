variable "subnet_a_id" {
  description = "ID de la subnet a usar para compute"
  type        = string
}

variable "subnet_b_id" {
  description = "ID de la subnet a usar para compute"
  type        = string
}

variable "ec2_security_group_id" {
  description = "ID de Security Group"
  type        = string
}

variable "target_group_arn" {
  description = "ARN Target Group al que se asociarán las instancias"
  type        = string
}


variable "portal_config_b64" {
  description = "Configuracion JSON del portal U3 codificada en Base64"
  type        = string
}

variable "portal_asg_name" {
  description = "Nombre del Auto Scaling Group del portal U3"
  type        = string
}
