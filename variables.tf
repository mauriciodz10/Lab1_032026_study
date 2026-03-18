variable "aws_region" {
  description = "Región AWS donde desplegar la infra"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Nombre del entorno: dev, staging, prod"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block principal de la VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Lista de CIDRs para subnets públicas (una por AZ)"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Lista de CIDRs para subnets privadas (una por AZ)"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Tu IP pública en formato CIDR para acceso SSH"
  type        = string
  # Sin default: debes ponerla en terraform.tfvars
  # Busca tu IP en: https://checkip.amazonaws.com
}

# ── Locals: valores derivados ────────────────────────
locals {
  name_prefix = "${var.environment}-lab1"

  # AZs disponibles en la región (tomamos las 2 primeras)
  azs = [
    "${var.aws_region}a",
    "${var.aws_region}b"
  ]
}