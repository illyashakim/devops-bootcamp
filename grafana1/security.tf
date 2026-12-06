module "my_sg" {
  source          = "terraform-aws-modules/security-group/aws"
  version         = "~> 6.0"
  name            = "grafana-sg"
  use_name_prefix = false
  vpc_id          = module.my_vpc.vpc_id
  ingress_rules = {
    ssh           = { cidr_ipv4 = "${chomp(data.http.myip.response_body)}/32", ip_protocol = "tcp", from_port = 22, to_port = 22 }
    prometheus    = { cidr_ipv4 = "${chomp(data.http.myip.response_body)}/32", ip_protocol = "tcp", from_port = 9090, to_port = 9090 }
    grafana       = { cidr_ipv4 = "${chomp(data.http.myip.response_body)}/32", ip_protocol = "tcp", from_port = 3000, to_port = 3000 }
    node_exporter = { cidr_ipv4 = "10.20.0.0/16", ip_protocol = "tcp", from_port = 9100, to_port = 9100 }
  }
  egress_rules = {
    all = { cidr_ipv4 = "0.0.0.0/0", ip_protocol = "-1" }
  }
}
