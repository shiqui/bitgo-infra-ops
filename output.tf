output "app_url" {
  description = "The HTTPS URL of your application provided by CloudFront"
  value       = "https://${aws_cloudfront_distribution.cdn.domain_name}"
}

output "alb_dns_name" {
  description = "The internal DNS name of the ALB (for debugging)"
  value       = aws_lb.main.dns_name
}
