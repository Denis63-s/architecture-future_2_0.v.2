terraform {
  required_version = ">= 1.5"
}

resource "terraform_data" "infrastructure_plan" {
  input = {
    project      = "future20"
    environment  = "dev"
    architecture = "Multi-domain cloud architecture"
    domains      = ["fintech", "ai", "clinics"]
    compliance   = ["HIPAA", "GDPR", "ФЗ-152", "ЦБ РФ"]
    components = {
      vpc            = "10.0.0.0/16 with public/private subnets"
      nat_gateway    = "Multi-AZ for secure outbound traffic"
      alb            = "HTTPS 443 with TLS 1.3"
      ec2_fintech    = "m6i.large (2 vCPU, 8 GiB RAM)"
      rds            = "PostgreSQL with AES-256 encryption"
      s3_datalake    = "Raw + processed layers with versioning"
    }
  }

  # Генерируем файл с описанием архитектуры через локальную команду
  provisioner "local-exec" {
    command = "echo FUTURE 2.0 — Целевая облачная архитектура & echo ========================================== & echo ✅ VPC: 10.0.0.0/16 с разделением на домены & echo ✅ Приватные подсети: финтех, ИИ, клиники & echo ✅ NAT Gateway: безопасный исходящий трафик & echo ✅ ALB: HTTPS 443 с TLS 1.3 & echo ✅ EC2: m6i.large для финтеха & echo ✅ RDS: PostgreSQL с шифрованием AES-256 & echo ✅ S3 Data Lake: raw + processed слои & echo ✅ Соответствие: HIPAA, GDPR, ФЗ-152 > infrastructure_plan.txt"
    interpreter = ["cmd", "/C"]
  }
}