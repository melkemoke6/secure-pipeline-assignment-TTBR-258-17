resource "aws_security_group" "web" {
  # checkov:skip=CKV2_AWS_5:Demo file, no server is attached
  name        = "web-sg"
  description = "SSH from the internal network only"

  ingress {
    description = "Internal SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
