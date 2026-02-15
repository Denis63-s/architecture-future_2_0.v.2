variable "project_name" {
  description = "Имя проекта (префикс для всех ресурсов)"
  type        = string
  default     = "future20"
}

variable "environment" {
  description = "Окружение (dev/stage/prod)"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "Регион AWS"
  type        = string
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  description = "CIDR блок для VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Список зон доступности"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "ami_id" {
  description = "AMI ID для EC2 инстансов (Amazon Linux 2)"
  type        = string
  default     = "ami-0a63f96e8c0f7a8d1" # eu-central-1 Amazon Linux 2
}

variable "ssl_certificate_arn" {
  description = "ARN SSL сертификата для ALB"
  type        = string
  default     = "arn:aws:acm:eu-central-1:123456789012:certificate/xxxxx"
}

variable "fintech_instance_count" {
  description = "Количество инстансов для финтех-домена"
  type        = number
  default     = 2
}

variable "fintech_instance_type" {
  description = "Тип инстанса для финтех-приложений"
  type        = string
  default     = "m6i.large" # 2 vCPU, 8 GiB RAM — оптимально для финансовых сервисов
}

variable "fintech_root_volume_size" {
  description = "Размер корневого диска для финтех-инстансов (GB)"
  type        = number
  default     = 30
}

variable "fintech_data_volume_size" {
  description = "Размер дополнительного диска для данных финтех (GB)"
  type        = number
  default     = 100
}

variable "rds_instance_class" {
  description = "Класс инстанса RDS"
  type        = string
  default     = "db.m6g.large" # Graviton для экономии + производительность
}

variable "rds_storage_gb" {
  description = "Размер хранилища RDS (GB)"
  type        = number
  default     = 200
}

variable "rds_username" {
  description = "Имя пользователя БД"
  type        = string
  sensitive   = true
}

variable "rds_password" {
  description = "Пароль БД"
  type        = string
  sensitive   = true
}