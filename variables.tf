variable "vpc_cidr" {
  description = "Bloque CIDR de la VPC"
  type        = string
}

variable "subnet_a_cidr" {
  description = "Bloque CIDR de la primera subred"
  type        = string
}

variable "subnet_b_cidr" {
  description = "Bloque CIDR de la segunda subred"
  type        = string
}

variable "availability_zones" {
  description = "Zonas de disponibilidad para las subredes"
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) == 2 && length(distinct(var.availability_zones)) == 2
    error_message = "Se deben proporcionar exactamente dos zonas de disponibilidad distintas."
  }
}

variable "alumno" {
  description = "Identificador del alumno"
  type        = string
  default     = "a02"
}

variable "curso" {
  description = "Identificador del curso"
  type        = string
  default     = "c50"
}

variable "x" {
  description = "Identificador numerico del portal"
  type        = number
  default     = 2
}

variable "aws_region" {
  description = "Region AWS para el despliegue"
  type        = string
  default     = "us-east-1"
}

variable "portal_version" {
  description = "Version de la aplicacion Portal"
  type        = string
  default     = "v3"
}

variable "build_ref" {
  description = "Referencia Git del build desplegado"
  type        = string
}

variable "replacement_reserve" {
  description = "Capacidad reservada para reemplazos"
  type        = number
  default     = 1

  validation {
    condition     = var.replacement_reserve >= 1 && var.replacement_reserve <= 3
    error_message = "La reserva debe estar entre 1 y 3 instancias."
  }
}

variable "max_load_seconds" {
  description = "Duracion maxima de una prueba de carga"
  type        = number
  default     = 300

  validation {
    condition     = var.max_load_seconds >= 5 && var.max_load_seconds <= 300
    error_message = "La duracion debe estar entre 5 y 300 segundos."
  }
}

variable "max_cpu_percent" {
  description = "Porcentaje maximo de CPU permitido para la carga"
  type        = number
  default     = 70

  validation {
    condition     = var.max_cpu_percent >= 10 && var.max_cpu_percent <= 70
    error_message = "El limite de CPU debe estar entre 10 y 70."
  }
}

variable "max_workers" {
  description = "Numero maximo de workers para la prueba de carga"
  type        = number
  default     = 2

  validation {
    condition     = contains([1, 2], var.max_workers)
    error_message = "El numero de workers debe ser 1 o 2."
  }
}

variable "portal_control_prefix" {
  description = "Prefijo S3 para la coordinacion del portal U3"
  type        = string
  default     = "na-u3-c50-a02/control/"
}

variable "portal_asg_name" {
  description = "Nombre del Auto Scaling Group del portal U3"
  type        = string
  default     = "na-u3-c50-a02-asg"
}
