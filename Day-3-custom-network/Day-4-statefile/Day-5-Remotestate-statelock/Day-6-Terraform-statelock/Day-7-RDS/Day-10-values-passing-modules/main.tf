module "dev" {
    source = "../Day-10-Tf-Module"
    bucket_name = "day-10-s3-yourname-2026"
    bucket_acl = "private"
    versioning_enabled = true
  
}

# Example: Adding 1 new resource (AWS S3 BUCKET)
resource "aws_s3_bucket" "extra_bucket" {
  bucket = "day-10-extra-s3-yourname-2026"
}