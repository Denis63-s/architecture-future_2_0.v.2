output "deployment_status" {
  value = "✅ Инфраструктура спроектирована согласно требованиям безопасности и масштабируемости"
}

output "compliance_standards" {
  value = join(" | ", terraform_data.infrastructure_plan.input.compliance)
}

output "domains" {
  value = terraform_data.infrastructure_plan.input.domains
}