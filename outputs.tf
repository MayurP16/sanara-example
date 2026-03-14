output "public_s3_bucket_name" {
  description = "Name of the deliberately public S3 bucket"
  value       = aws_s3_bucket.public_bucket.bucket
}

output "public_s3_bucket_arn" {
  description = "ARN of the deliberately public S3 bucket"
  value       = aws_s3_bucket.public_bucket.arn
}
