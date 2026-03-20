terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.regiao
}

resource "aws_instance" "servidor_aula" {
  ami           = "ami-0440d3b780d96b29d"
  instance_type = var.tipo_instancia

  tags = {
    Name = "Instancia-Refatorada"
  }
}
