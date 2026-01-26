# BizflyCloud Simple Storage Bucket submodule

This submodule help create a simple storage bucket on BizflyCloud

## Usage

```hcl
module "a_bucket" {
  source  = "tofu-modules/simple-storage/bizflycloud//modules/bucket"
  version = "~>0.1.0"

  name          = "name-of-a-bucket"
  location      = "hn"
  storage_class = "STANDARD" # "COLD"
  acl           = "public-read" # private, public-read, public
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~>1.10 |
| <a name="requirement_bizflycloud"></a> [bizflycloud](#requirement\_bizflycloud) | ~>0.3.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_bizflycloud"></a> [bizflycloud](#provider\_bizflycloud) | ~>0.3.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [bizflycloud_simple_storage_bucket.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/simple_storage_bucket) | resource |
| [bizflycloud_simple_storage_bucket_acl.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/simple_storage_bucket_acl) | resource |
| [bizflycloud_simple_storage_bucket_cors.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/simple_storage_bucket_cors) | resource |
| [bizflycloud_simple_storage_bucket_versioning.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/simple_storage_bucket_versioning) | resource |
| [bizflycloud_simple_storage_bucket_website_config.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/simple_storage_bucket_website_config) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | (Required) The name of bucket. | `string` | n/a | yes |
| <a name="input_acl"></a> [acl](#input\_acl) | (Optional) The acl of bucket. | `string` | `"private"` | no |
| <a name="input_cors"></a> [cors](#input\_cors) | (Optional) The CORS config. | <pre>list(object({<br/>    allowed_origin  = string<br/>    allowed_methods = list(string)<br/>    allowed_headers = list(string)<br/>    max_age_seconds = number<br/>  }))</pre> | `[]` | no |
| <a name="input_create"></a> [create](#input\_create) | (Optional) Determines whether resources will be created (affects all resources). Default is TRUE. | `bool` | `true` | no |
| <a name="input_location"></a> [location](#input\_location) | (Optional) The location of bucket. | `string` | `"hn"` | no |
| <a name="input_storage_class"></a> [storage\_class](#input\_storage\_class) | (Optional) The storage class of bucket. | `string` | `"STANDARD"` | no |
| <a name="input_versioning"></a> [versioning](#input\_versioning) | (Optional) Enable versioning resource feature. | `bool` | `false` | no |
| <a name="input_website_config"></a> [website\_config](#input\_website\_config) | (Optional) The static website config. | <pre>object({<br/>    index = string<br/>    error = string<br/>  })</pre> | <pre>{<br/>  "error": "error.html",<br/>  "index": "index.html"<br/>}</pre> | no |
| <a name="input_website_enabled"></a> [website\_enabled](#input\_website\_enabled) | (Optional) Enable static website feature. | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket_endpoint"></a> [bucket\_endpoint](#output\_bucket\_endpoint) | The endpoint of bucket. |
| <a name="output_bucket_name"></a> [bucket\_name](#output\_bucket\_name) | The name of bucket. |
| <a name="output_bucket_url"></a> [bucket\_url](#output\_bucket\_url) | The URL of bucket. |
| <a name="output_website_url"></a> [website\_url](#output\_website\_url) | The publicly accessible web address of bucket. |
<!-- END_TF_DOCS -->

## Contributing

All code contributions must go through a pull request and approved by a core developer before being merged.
This is to ensure proper review of all the code.

Fork the project, create a feature branch, and send a pull request.

If you would like to help take a look at the [list of issues](https://github.com/tofu-modules/bizflycloud-simple-storage/issues).

## License

This project is released under the MIT License.   
Copyright © 2026 [Oanh Nguyen](https://github.com/oanhnn)   
Please see [License File](https://github.com/tofu-modules/bizflycloud-simple-storage/blob/main/LICENSE) for more information.
