output "public_key" {
  value = aws_lightsail_instance.example.public_ip_address
}

output "username" {
  value = aws_lightsail_instance.example.username
}

output "ssh_key" {
  value = "ssh -i ${local_file.ssh_key.filename} ${aws_lightsail_instance.example.username}@${aws_lightsail_instance.example.public_ip_address}"
  }