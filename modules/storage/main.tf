resource "aws_s3_bucket" "portal_control" {
  bucket = "na-u3-c50-a02-${var.aws_account_id}-control"
  tags = {
    Name      = "na-u3-c50-a02-control"
    Proyecto  = "NexoAndes"
    Fase      = "U3"
    Alumno    = "a02"
    Curso     = "c50"
    Proveedor = "AWS"
  }
}

#Establece los accesos al bucket bloquenado acceso publico
resource "aws_s3_bucket_public_access_block" "portal_control" {
  bucket = aws_s3_bucket.portal_control.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

#SSE
resource "aws_s3_bucket_server_side_encryption_configuration" "portal_control" {
  bucket = aws_s3_bucket.portal_control.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
