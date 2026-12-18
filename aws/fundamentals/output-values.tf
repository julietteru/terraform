resource "aws_eip" "lb_output"{
    domain = "vpc"
}

output "public-ip" {
  value = aws_eip.lb.public_ip
}