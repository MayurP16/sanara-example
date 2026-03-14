resource "aws_s3_bucket" "public_bucket_access_logs" {
  bucket_prefix = "public_bucket-access-logs-"
}

resource "aws_s3_bucket_logging" "public_bucket_logging" {
  bucket        = aws_s3_bucket.public_bucket.id
  target_bucket = aws_s3_bucket.public_bucket_access_logs.id
  target_prefix = "logs/"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "public_bucket_sse" {
  bucket = aws_s3_bucket.public_bucket.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = "alias/aws/s3"
    }
  }
}

resource "aws_s3_bucket_versioning" "public_bucket_versioning" {
  bucket = aws_s3_bucket.public_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "public_bucket_access_logs_pab" {
  bucket                  = aws_s3_bucket.public_bucket_access_logs.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "public_bucket_access_logs_sse" {
  bucket = aws_s3_bucket.public_bucket_access_logs.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = "alias/aws/s3"
    }
  }
}

resource "aws_s3_bucket_versioning" "public_bucket_access_logs_versioning" {
  bucket = aws_s3_bucket.public_bucket_access_logs.id
  versioning_configuration {
    status = "Enabled"
  }
}
