resource "bizflycloud_simple_storage_bucket" "this" {
  count = var.create ? 1 : 0

  name                  = var.name
  location              = var.location
  default_storage_class = var.storage_class
}

resource "bizflycloud_simple_storage_bucket_acl" "this" {
  count = var.create ? 1 : 0

  bucket_name = bizflycloud_simple_storage_bucket.this[0].name
  acl         = var.acl
}

resource "bizflycloud_simple_storage_bucket_cors" "this" {
  count = var.create && length(var.cors) > 0 ? 1 : 0

  bucket_name = bizflycloud_simple_storage_bucket.this[0].name

  dynamic "rules" {
    for_each = var.cors
    content {
      allowed_origin  = rules.value.allowed_origin
      allowed_methods = rules.value.allowed_methods
      allowed_headers = rules.value.allowed_headers
      max_age_seconds = rules.value.max_age_seconds
    }
  }
}

# TODO: implement for disabled versioning
resource "bizflycloud_simple_storage_bucket_versioning" "this" {
  count = var.create && var.versioning ? 1 : 0

  bucket_name = bizflycloud_simple_storage_bucket.this[0].name
  versioning  = true
}

resource "bizflycloud_simple_storage_bucket_website_config" "this" {
  count = var.create && var.website_enabled ? 1 : 0

  bucket_name = bizflycloud_simple_storage_bucket.this[0].name
  index       = var.website_config.index
  error       = var.website_config.error
}
