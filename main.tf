terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "mock_access_key"
  secret_key                  = "mock_secret_key"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  
  # 👇 ADD THIS LINE FOR LOCALSTACK S3
  s3_use_path_style           = true 

  endpoints {
    s3  = "http://localhost:4566"
    sqs = "http://localhost:4566"
  }
}

# Create a test S3 Bucket
resource "aws_s3_bucket" "test_bucket" {
  bucket = "pauldev-local-test-bucket"
}

# Create a test SQS Queue
resource "aws_sqs_queue" "test_queue" {
  name = "pauldev-local-test-queue"
}