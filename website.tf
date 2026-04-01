module "s3_cloudfront_website" {
  source = "./modules/s3-cloudfront-website"

  namespace   = var.namespace
  environment = var.environment
  name        = "frontend"
  builds_dir  = "${path.module}/builds"
}

output "app_url" {
  value = "https://${module.s3_cloudfront_website.cloudfront_domain_name}"
}