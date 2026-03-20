resource "aws_vpc" "main" {
      cidr_block = var.vpc_cidr             # ipaddress block - varaibles.tf 
      enable_dns_hostnames = true 
      enable_dns_support = true 

      tags = {
        Name           = "${var.environtment}-vpc" 
        Environtment   = var.environtment
      }
}

resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs)   # variables.tf 
  vpc_id = aws_vpc.main.id 
  cidr_block = var.public_subnet_cidrs[count.index]  # variables.tf 
  availability_zone = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name         = "${var.environtment}-public-subnet-${count.index + 1}"
    Environtment = var.environtment
    Type = "public"
  }
}

resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidrs)   # variables.tf 
  vpc_id = aws_vpc.main.id 
  cidr_block = var.private_subnet_cidrs[count.index]  # variables.tf 
  availability_zone = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name         = "${var.environtment}-private-subnet-${count.index + 1}"
    Environtment = var.environtment
    Type = "private"
  }
}

# output , adalah value yg dapat kita gunakan untuk module lain
output "vpc_id" {
  value = aws_vpc.id 
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}

