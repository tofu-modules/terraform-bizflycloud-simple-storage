output "bucket_name" {
  value       = try(bizflycloud_simple_storage_bucket.this[0].name)
  description = "The name of bucket."
}

output "bucket_endpoint" {
  value       = try("https://${bizflycloud_simple_storage_bucket.this[0].location}.ss.bfcplatform.vn")
  description = "The endpoint of bucket."
}

output "bucket_url" {
  value       = try("https://${bizflycloud_simple_storage_bucket.this[0].name}.${bizflycloud_simple_storage_bucket.this[0].location}.ss.bfcplatform.vn")
  description = "The URL of bucket."
}

# output "website_url" {
#   value       = try(bizflycloud_simple_storage_bucket_website_config.this[0].website_url)
#   description = "The publicly accessible web address of bucket."
# }
