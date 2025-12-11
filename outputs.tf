output "server_public_ip" {
  description = "The public IP address of the application server."
  value = length(aws_instance.app_server) > 0 ? aws_instance.app_server[0].public_ip : "No server deployed in this workspace."
}