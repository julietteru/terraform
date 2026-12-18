resource "aws_security_group" "allow_tls_var" {
    name = "variables-sg"
    description = "sg created to test terraform central variables"
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4_var" {
    security_group_id =  aws_security_group.allow_tls_var.id
    cidr_ipv4 = var.vpn_ip
    from_port = var.app_port
    ip_protocol = "tcp"
    to_port = var.app_port
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ssh_var" {
    security_group_id =  aws_security_group.allow_tls_var.id
    cidr_ipv4 = var.vpn_ip
    from_port = var.ssh_port
    ip_protocol = "tcp"
    to_port = var.ssh_port
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ftp_var" {
    security_group_id =  aws_security_group.allow_tls_var.id
    cidr_ipv4 = var.vpn_ip
    from_port = var.ftp_port
    ip_protocol = "tcp"
    to_port = var.ftp_port
}