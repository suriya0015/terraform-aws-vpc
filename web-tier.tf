resource "aws_instance" "web" {
  ami           = "ami-0abcdef1234567890" # ❗ Replace this with a valid Amazon Linux 2 AMI for your region
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.public.id
  security_groups = [aws_security_group.web_sg.id]
  user_data = <<-EOF
              #!/bin/bash
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "Welcome to Web Tier!" > /var/www/html/index.html
              EOF
  tags = {
    Name = "Web-Tier"
  }
}
