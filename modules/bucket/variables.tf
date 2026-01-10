variable "create" {
  description = "(Optional) Determines whether resources will be created (affects all resources). Default is TRUE."
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  description = "(Required) The name of bucket."
}

variable "location" {
  type        = string
  description = "(Optional) The location of bucket."
  default     = "hn"
  validation {
    condition     = contains(["hn", "hcm"], var.location)
    error_message = "Select one of 'hn' or 'hcm'"
  }
}

variable "storage_class" {
  type        = string
  description = "(Optional) The storage class of bucket."
  default     = "STANDARD"
  validation {
    condition     = contains(["STANDARD", "COLD"], var.storage_class)
    error_message = "Select one of 'STANDARD' or 'COLD'"
  }
}

variable "acl" {
  type        = string
  description = "(Optional) The acl of bucket."
  default     = "private"
  validation {
    condition     = contains(["private", "public-read"], var.acl)
    error_message = "Select one of 'private' or 'public-read'"
  }
}

variable "versioning" {
  type        = bool
  description = "(Optional) Enable versioning resource feature."
  default     = false
}

variable "website_enabled" {
  type        = bool
  description = "(Optional) Enable static website feature."
  default     = false
}

variable "website_config" {
  type = object({
    index = string
    error = string
  })
  description = "(Optional) The static website config."
  default = {
    index = "index.html"
    error = "error.html"
  }
}

variable "cors" {
  type = list(object({
    allowed_origin  = string
    allowed_methods = list(string)
    allowed_headers = list(string)
    max_age_seconds = number
  }))
  description = "(Optional) The CORS config."
  default     = []
}
