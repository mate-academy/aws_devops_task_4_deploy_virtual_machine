# Uncomment the ami datasource to get the AMI id for your ec2 instance: 
data "aws_ami" "virtual-machine-ec2" {
   most_recent = true
   owners      = ["amazon"]

   filter {
     name = "name"
     values = ["amzn2-ami-hvm-*-gp2"]
   }

   filter {
     name   = "root-device-type"
     values = ["ebs"]
   }

   filter {
     name   = "virtualization-type"
     values = ["hvm"]
   }

   filter {
     name   = "architecture"
     values = ["x86_64"]
   }
 }

# create a key pair
resource "aws_key_pair" "ssh-key" {
  key_name = "ssh-key"
  public_key = file("C:\\Users\\tkudi\\.ssh\\id_rsa.pub")
}
# create an ec2 instance 
resource "aws_instance" "virtual-machine-ec2" {
  ami = data.aws_ami.virtual-machine-ec2.id
  instance_type = "t2.micro"
  subnet_id = var.subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids = [var.security_group_id]
  key_name = aws_key_pair.ssh-key.key_name
  user_data = file("${path.module}/install-grafana.sh")

  tags = {
    Name = "mate-aws-grafana-lab"
  }

}
