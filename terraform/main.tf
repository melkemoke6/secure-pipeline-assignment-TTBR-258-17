resource "aws_security_group" "web" {
  #checkov:skip=CKV2_AWS_5:Demo group is not attached to a server
  name        = "web-sg"
  description = "Web server security group"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
