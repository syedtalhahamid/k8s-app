provider "aws" { region = "us-east-1" }

resource "aws_instance" "flask_app" {
  ami           = "ami-0360c520857e3138f"
  instance_type = "t3.medium"
  key_name      = "my-key"
  tags = { Name = "FlaskAppNode" }
}

output "public_ip" {
  value = aws_instance.flask_app.public_ip
}
