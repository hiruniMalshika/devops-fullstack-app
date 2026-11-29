output "instance_public_ip" {
  description = "Public IP address of the EC2 server"
  value       = aws_instance.app_server.public_ip
}

output "ssh_command" {
  description = "SSH command to connect to the server"
  value       = "ssh -i ~/.ssh/id_ed25519 ubuntu@${aws_instance.app_server.public_ip}"
}