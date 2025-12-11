# Upload local public key to AWS
resource "aws_key_pair" "deployer" {
  key_name   = "project-gen-key-${var.owner}"
  public_key = file(var.public_key_path)
}

# Security Group for web server
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = aws_vpc.exam_vpc.id

  # Ingress: HTTP from anywhere
  ingress {
    description      = "HTTP"
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  # Ingress: SSH from your IP (or 0.0.0.0/0 if exam requires)
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_cidr]
  }

  # Egress: allow all
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-server-sg-${var.owner}"
  }
}
