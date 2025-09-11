provider "aws" { region = "us-east-1" }

resource "aws_instance" "flask_app" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.medium"
  key_name      = "my-key"
  tags = { Name = "FlaskAppNode" }
}

output "public_ip" {
  value = aws_instance.flask_app.public_ip
}
