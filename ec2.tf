resource "aws_instance" "app_server" {
  ami           = "ami-0f559c3642608c138"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.private_subnet.id

  user_data = <<-EOF
              #!/bin/bash
              sudo yum install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              echo "DevOps 3 Tier Architecture Project" > /usr/share/nginx/html/index.html
              EOF

  tags = {
    Name = "nginx-app-server"
  }
}
