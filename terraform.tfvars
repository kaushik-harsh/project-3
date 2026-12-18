aws_region  = "ap-southeast-2"
project_name = "ha-web-app"

vpc_cidr = "10.20.0.0/16"

public_subnet_cidrs = [
  "10.20.1.0/24",
  "10.20.2.0/24"
]

private_subnet_cidrs = [
  "10.20.11.0/24",
  "10.20.12.0/24"
]

instance_type = "t3.micro"

desired_capacity = 2
min_size         = 2
max_size         = 4

# Required for private EC2 instances to download
# and install the Apache web server using User Data.
enable_nat_gateway = true

common_tags = {
  Project     = "HA-Web-App"
  Environment = "Learning"
  ManagedBy   = "Terraform"
}