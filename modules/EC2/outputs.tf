output "public_ip" {
  value = aws_instance.web.public_ip
}

output "sg_id" {
  value = aws_security_group.web_sg.id
}
