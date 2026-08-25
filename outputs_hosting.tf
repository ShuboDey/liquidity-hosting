# ─────────────────────────────────────────────────────────────
# Add these to your existing terraform/outputs.tf
# ─────────────────────────────────────────────────────────────

output "cloudfront_url" {
  description = "Raw CloudFront URL (before DNS propagates)"
  value       = "https://${aws_cloudfront_distribution.dashboard.domain_name}"
}

output "dashboard_url" {
  description = "Your live dashboard URL"
  value       = "https://dashboard.shubodey.site"
}

output "s3_bucket_name" {
  description = "S3 bucket name — used in the deploy script"
  value       = aws_s3_bucket.dashboard.id
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID — used to invalidate cache after deploy"
  value       = aws_cloudfront_distribution.dashboard.id
}
