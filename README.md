# Project 03 - Highly Available Web Application on AWS

## Overview

Deploy a highly available web application using AWS and Terraform.

The application runs on EC2 instances in private subnets.
An Application Load Balancer distributes incoming HTTP traffic
across the instances.

An Auto Scaling Group maintains the desired number of instances
and can scale based on average CPU utilization.

## Architecture

- Custom VPC
- Two Availability Zones
- Two public subnets
- Two private subnets
- Internet Gateway
- NAT Gateway
- Application Load Balancer
- Target Group
- EC2 Launch Template
- Auto Scaling Group
- IAM role and instance profile
- Application and ALB Security Groups
- CPU-based target tracking policy

## Application

Amazon Linux 2023 is used for EC2 instances.

EC2 User Data automatically installs Apache HTTP Server
and creates a sample web page.

The page displays the EC2 instance ID and Availability Zone.

## Security

- ALB accepts HTTP traffic from the internet.
- EC2 instances do not receive public IP addresses.
- Application instances accept HTTP only from the ALB Security Group.
- EC2 uses an IAM role for Systems Manager permissions.
- IMDSv2 is required for instance metadata access.

## Deployment

Initialize:

terraform init

Format:

terraform fmt

Validate:

terraform validate

Review:

terraform plan

Deploy:

terraform apply

View application URL:

terraform output application_url

Destroy:

terraform destroy

## Cost Considerations

The project creates billable resources including:

- Application Load Balancer
- EC2 instances
- NAT Gateway
- Elastic IP

Destroy resources after testing.

## Learning Objectives

- Understand EC2 and AMIs.
- Understand Launch Templates.
- Understand Application Load Balancers.
- Understand Target Groups and health checks.
- Understand Auto Scaling Groups.
- Understand IAM roles and instance profiles.
- Understand EC2 User Data.
- Understand private subnet internet access.
- Deploy infrastructure using Terraform.