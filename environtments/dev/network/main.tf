# setting terrafor version
# creta bucket to save 
terraform {
    required_version = ">=1.0"
    backend "s3" {
        bucket          = "mycompany-terraform-state"
        key             = "dev/network/terraform.tfstate"
        region          = "us-east-1"
        dynamodb_table  = "terraform-state-locks"
        encrypt         = true
    }
}

provider "aws" {
  region = "us-east-1"
}

#invoke module1 network yg telah kita buat 
module "network" {
    source = "../../../module/networking"

    # ini disesuaikan dengan variables
    environtment = "dev"
    vpc_cidr = "10.0.0.0/16"
    public_subnet_cidrs = ["10.0.1.0/24","10.0.2.0/24"]
    private_subnet_cidrs = ["10.0.10.0/24","10.0.11.0/24"] 
}

