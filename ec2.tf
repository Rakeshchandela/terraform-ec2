resource "aws_instance" "web" {
  ami           = "ami-0144277607031eca2"
  instance_type = "t2.micro"
  subnet_id = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  key_name      = aws_key_pair.deployer.key_name
  associate_public_ip_address = true

  

  
  tags = {
    Name = "demo-terraform"
  }
}