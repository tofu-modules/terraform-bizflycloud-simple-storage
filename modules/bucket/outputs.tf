output "bucket_name" {
  value       = try(bizflycloud_simple_storage_bucket.this[0].name)
  description = "The name of bucket."
}

# output "website_url" {
#   value       = try(bizflycloud_simple_storage_bucket_website_config.this[0].website_url)
#   description = "The publicly accessible web address where the bucket’s website can be viewed."
# }
