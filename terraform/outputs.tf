output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs keyed by name"
  value       = { for k, v in aws_subnet.this : k => v.id if local.subnets[k].tier == "public" }
}

output "private_app_subnet_ids" {
  description = "Private application subnet IDs keyed by name"
  value       = { for k, v in aws_subnet.this : k => v.id if local.subnets[k].tier == "private-app" }
}

output "private_db_subnet_ids" {
  description = "Private database subnet IDs keyed by name"
  value       = { for k, v in aws_subnet.this : k => v.id if local.subnets[k].tier == "private-db" }
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.main.id
}

output "nat_public_ip" {
  description = "NAT Gateway Elastic IP"
  value       = aws_eip.nat.public_ip
}

output "security_group_ids" {
  description = "Security group IDs by tier"
  value = {
    alb = aws_security_group.alb.id
    app = aws_security_group.app.id
    db  = aws_security_group.db.id
  }
}