output "vpc_id" {
  description = "ID de la VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs de las subnets públicas"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs de las subnets privadas"
  value       = aws_subnet.private[*].id
}

output "web_instance_public_ip" {
  description = "IP pública de la EC2"
  value       = aws_instance.web.public_ip
}

output "web_instance_public_dns" {
  description = "DNS público de la EC2"
  value       = aws_instance.web.public_dns
}

#output "ssh_command" {
#  description = "Comando SSH listo para copiar"
#  value       = "ssh -i ~/.ssh/id_rsa ec2-user@${aws_instance.web.public_ip}"
#}

output "ssh_command" {
  value = "ssh -i ~/.ssh/devops-lab-key ec2-user@${aws_instance.web.public_ip}"
}

output "nginx_url" {
  description = "URL para verificar que Nginx está corriendo"
  value       = "http://${aws_instance.web.public_ip}"
}