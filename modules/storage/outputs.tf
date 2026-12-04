output "portal_control_bucket_name" {
  description = "Nombre del bucket S3 de coordinación del portal U3"
  value       = aws_s3_bucket.portal_control.id
}
