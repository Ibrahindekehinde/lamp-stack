# Generates a secure private key and encodes it as PEM
resource "tls_private_key" "ec2_key" {
    algorithm = "RSA"
    rsa_bits = 2048
}
#Create the Key pair
resource "aws_lightsail_key_pair" "ec2_key" {
  name   = "week9d1"
  public_key = tls_private_key.ec2_key.public_key_openssh
}

#save file
resource "local_file" "ssh_key" {
    filename = "week9d1.pem"
    content = tls_private_key.ec2_key.private_key_pem
  
}

resource "aws_lightsail_instance" "example" {
  name              = "lamp-server"
  availability_zone = "us-east-1a"
  blueprint_id      = "centos_stream_9"
  bundle_id         = "nano_3_0"
  key_pair_name     = "week9d1"
}
