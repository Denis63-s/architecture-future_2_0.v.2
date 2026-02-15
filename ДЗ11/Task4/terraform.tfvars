project_name = "future20"
environment  = "dev"
aws_region   = "eu-central-1"

availability_zones = ["eu-central-1a", "eu-central-1b"]

fintech_instance_count    = 2
fintech_instance_type     = "m6i.large"
fintech_root_volume_size  = 30
fintech_data_volume_size  = 100

rds_instance_class = "db.m6g.large"
rds_storage_gb     = 200
rds_username       = "admin"
rds_password       = "SecurePass123!" # В продакшене использовать AWS Secrets Manager

ssl_certificate_arn = "arn:aws:acm:eu-central-1:123456789012:certificate/xxxxx"