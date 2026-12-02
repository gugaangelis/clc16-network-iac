variable "region" {
  description = "Regiao AWS onde a infraestrutura sera criada"
  type        = string
  default     = "us-east-1"
}

variable "vpc_name" {
  description = "Nome (tag Name) da VPC"
  type        = string
  default     = "vpc-automation-clc16-gustavo-angelis"
}

variable "az_1a" {
  description = "Zona de disponibilidade A"
  type        = string
  default     = "us-east-1a"
}

variable "az_1c" {
  description = "Zona de disponibilidade C"
  type        = string
  default     = "us-east-1c"
}

variable "flow_logs_bucket_arn" {
  description = "ARN do bucket S3 de destino dos VPC Flow Logs"
  type        = string
  default     = "arn:aws:s3:::terraform-state-gustavo-angelis-clc16-211125440922-us-east-1-an"
}
