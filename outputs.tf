output "control_public_ip" {
  value = aws_instance.control.public_ip
}

output "web_public_ips" {
  value = [for i in aws_instance.web : i.public_ip]
}

output "private_key" {
  value     = tls_private_key.key.private_key_pem
  sensitive = true
}