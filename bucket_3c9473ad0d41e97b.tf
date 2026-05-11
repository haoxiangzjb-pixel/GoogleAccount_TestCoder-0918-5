resource "aws_s3_bucket" "example" {
  bucket = "my-unique-s3-bucket-example"

  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
  }
}
