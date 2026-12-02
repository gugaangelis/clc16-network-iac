# clc16-network-iac

Atividade final de Cloud Infrastructure Automation: infraestrutura de rede na AWS provisionada com Terraform e GitHub Actions.

## Recursos criados

| Recurso | Detalhes |
|---|---|
| VPC | `172.16.0.0/16`, com VPC Flow Logs enviados para S3 |
| Subnets públicas | `172.16.1.0/24` (us-east-1a) e `172.16.2.0/24` (us-east-1c) |
| Subnets privadas | `172.16.10.0/24` (us-east-1a) e `172.16.20.0/24` (us-east-1c) |
| Internet Gateway | Rota `0.0.0.0/0` na route table pública, compartilhada pelas duas subnets públicas |
| NAT Gateways | Um por zona, cada um com seu Elastic IP e sua route table privada |
| Default Security Group | Sem regras (bloqueia todo o tráfego) |

## Estrutura

| Arquivo | Conteúdo |
|---|---|
| `providers.tf` | Provider AWS (versão fixada) |
| `backend.tf` | State remoto no S3, com lock e criptografia |
| `variables.tf` | Região, nome da VPC, zonas de disponibilidade e bucket dos Flow Logs |
| `main.tf` | Recursos de rede |
| `outputs.tf` | IDs dos recursos criados |

## Pipeline

- **Checkov** (`.github/workflows/checkov.yaml`): roda em todo pull request para `main` e verifica vulnerabilidades no código Terraform.
- **Deploy** (`.github/workflows/apply.yaml`): roda em push na `main` e executa `fmt -check`, `init`, `validate`, `plan` e `apply` do plano gerado.

As credenciais da AWS ficam nos secrets do environment `production`.

## Uso local

```bash
terraform init
terraform plan
terraform destroy   # ao fim do lab, para não pagar pelos NAT Gateways
```
