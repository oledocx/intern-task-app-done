output "public_ip" {
  description = "EC2 instance public IP"
  value       = aws_instance.app.public_ip
}

output "app_port" {
  description = "Application port"
  value       = local.app_port
}
