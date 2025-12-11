# Find latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-ebs"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux2.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = aws_key_pair.deployer.key_name

  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install -y nginx1
              systemctl enable nginx
              systemctl start nginx
              cat > /usr/share/nginx/html/index.html <<HTML
              <html>
                <head><title>Project Genesis</title></head>
                <body>
                  <h1>Project Genesis SUCCESS! Deployed by ${var.owner}</h1>
                </body>
              </html>
              HTML
              EOF

  tags = {
    Name = "project-gen-web-${var.owner}"
  }
}
