terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.28.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "time_sleep" "wait_120_sec" {
  create_duration = "180s"
}