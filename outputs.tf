output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = {
    for name, subnet in aws_subnet.public :
    name => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = {
    for name, subnet in aws_subnet.private :
    name => subnet.id
  }
}

output "availability_zones" {
  description = "Availability Zones used"
  value       = local.azs
}

output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "application_url" {
  description = "URL to access the application"
  value       = "http://${aws_lb.main.dns_name}"
}

output "target_group_arn" {
  description = "Application Target Group ARN"
  value       = aws_lb_target_group.app.arn
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.app.name
}

output "launch_template_id" {
  description = "EC2 Launch Template ID"
  value       = aws_launch_template.app.id
}

output "nat_gateway_id" {
  description = "NAT Gateway ID, if enabled"
  value       = var.enable_nat_gateway ? aws_nat_gateway.main[0].id : null
}