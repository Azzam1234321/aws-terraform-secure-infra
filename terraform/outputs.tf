output "app_public_ip" {
  description = "Public IP address of the EC2 server"
  value       = aws_instance.app_server.public_ip
}

output "app_url" {
  description = "Direct URL to access the deployed container"
  value       = "http://${aws_instance.app_server.public_ip}:8080"
}