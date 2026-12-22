data "aws_caller_identity" "current" {}

locals {
  # Bucket names are global, so add the account ID to keep them unique
  prefix = "${var.project}-${data.aws_caller_identity.current.account_id}"
}

resource "aws_s3_bucket" "landing" {
  bucket        = "${local.prefix}-landing"
  force_destroy = true # sandbox only: lets destroy remove a non-empty bucket
}

resource "aws_s3_bucket_versioning" "landing" {
  bucket = aws_s3_bucket.landing.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "landing" {
  bucket = aws_s3_bucket.landing.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "landing" {
  bucket                  = aws_s3_bucket.landing.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}