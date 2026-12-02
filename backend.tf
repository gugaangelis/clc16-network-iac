terraform {
  backend "s3" {
    bucket       = "terraform-state-gustavo-angelis-clc16-211125440922-us-east-1-an"
    key          = "terraform/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}
