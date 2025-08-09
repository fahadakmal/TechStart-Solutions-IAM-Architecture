#===========================================
# S3 BUCKET FOR ECS TESTING
#===========================================

# Main S3 bucket
resource "aws_s3_bucket" "app_data_bucket" {
 bucket = "${lower(replace(local.name_prefix, "_", "-"))}-${var.s3_configuration.bucket_name}"
  force_destroy = true  # Good for testing - allows deletion with objects
  
  tags = merge(local.common_tags, {
    ServiceType = "S3"
    Purpose     = "Application-Data-Storage"
    TestingRole = "ECS-Task-Access"
  })
}

# Bucket versioning (separate resource in modern Terraform)
resource "aws_s3_bucket_versioning" "app_data_versioning" {
  bucket = aws_s3_bucket.app_data_bucket.id
  
  versioning_configuration {
    status = "Enabled"
  }
}

# Bucket ACL (separate resource)
resource "aws_s3_bucket_acl" "app_data_acl" {
  bucket = aws_s3_bucket.app_data_bucket.id
  acl    = "private"
  
  depends_on = [aws_s3_bucket_ownership_controls.app_data_ownership]
}

# Bucket ownership controls (required for ACL)
resource "aws_s3_bucket_ownership_controls" "app_data_ownership" {
  bucket = aws_s3_bucket.app_data_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# KMS key for encryption
resource "aws_kms_key" "s3_encryption_key" {
  description             = "TechStart S3 bucket encryption key"
  deletion_window_in_days = 10
  
  tags = merge(local.common_tags, {
    Purpose = "S3-Encryption"
  })
}

# KMS key alias for easier reference
resource "aws_kms_alias" "s3_encryption_key_alias" {
  name          = "alias/${local.name_prefix}-s3-encryption"
  target_key_id = aws_kms_key.s3_encryption_key.key_id
}

# Bucket encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "app_data_encryption" {
  bucket = aws_s3_bucket.app_data_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.s3_encryption_key.arn
      sse_algorithm     = "aws:kms"
    }
    bucket_key_enabled = true  # Cost optimization
  }
}

# Lifecycle configuration
resource "aws_s3_bucket_lifecycle_configuration" "app_data_lifecycle" {
  bucket = aws_s3_bucket.app_data_bucket.id


  rule {
    id     = "transition_to_glacier"
    status = "Enabled"

    filter {
      prefix = "data/"
    }

    expiration {
      days = 365  # Keep for 1 year
    }

    transition {
      days          = 30
      storage_class = "STANDARD_IA"  # Cheaper than Glacier for testing
    }

    transition {
      days          = 90
      storage_class = "GLACIER"
    }
  }
}

# Block public access (security best practice)
resource "aws_s3_bucket_public_access_block" "app_data_public_block" {
  bucket = aws_s3_bucket.app_data_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
