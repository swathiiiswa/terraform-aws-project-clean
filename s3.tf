resource "aws_s3_bucket" "project_bucket" {
  bucket = "swathi-terraform-project-bucket-2026"

  tags = {
    Name = "Project-Bucket"
  }
}