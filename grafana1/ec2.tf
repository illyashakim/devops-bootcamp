data "aws_ami" "my_ami" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd*/ubuntu-noble-24.04-amd64-server-*"]
  }
}
resource "aws_key_pair" "ansible_key" {
  key_name   = "grafana-bootcamp-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}
module "node1" {
  source                 = "terraform-aws-modules/ec2-instance/aws"
  version                = "~> 6.0"
  name                   = "grafana-node1"
  ami                    = data.aws_ami.my_ami.id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.ansible_key.key_name
  subnet_id              = module.my_vpc.public_subnets[0]
  create_security_group  = false
  vpc_security_group_ids = [module.my_sg.id]
}
module "node2" {
  source                 = "terraform-aws-modules/ec2-instance/aws"
  version                = "~> 6.0"
  name                   = "grafana-node2"
  ami                    = data.aws_ami.my_ami.id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.ansible_key.key_name
  subnet_id              = module.my_vpc.public_subnets[0]
  create_security_group  = false
  vpc_security_group_ids = [module.my_sg.id]
}
