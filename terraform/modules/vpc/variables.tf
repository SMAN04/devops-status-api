variable "vpc_cidr" {
    description = "CIDR block for the VPC"
    type        = string
}

variable "public_subnet_1_cidr" {
    description = "CIDR block for the public subnet 1"
    type        = string
}

variable "public_subnet_2_cidr" {
    description = "CIDR block for the public subnet 2"
    type        = string
}

variable "availability_zone_1" {
    description = "Availability zone for the public subnet 1"
    type        = string
}

variable "availability_zone_2" {
    description = "Availability zone for the public subnet 2"
    type        = string
}

variable "project_name" {
  description = "Project name used for resource tags"
  type        = string
}

variable "private_subnet_1_cidr" {
  description = "CIDR block for private subnet1"
  type = string
}

variable "private_subnet_2_cidr" {
  description = "CIDR block for private subnet2"
  type = string
}