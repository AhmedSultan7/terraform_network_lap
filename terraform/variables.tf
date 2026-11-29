variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "project_name" {
  description = "Project name used in resource names"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. lab, dev, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Number of Availability Zones to use"
  type        = number
  default     = 2
}

variable "app_port" {
  description = "Port the application tier listens on"
  type        = number
  default     = 8080
}

variable "db_port" {
  description = "Port the database tier listens on"
  type        = number
  default     = 5432
}