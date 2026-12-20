variable "static_web_app_id" {
  type        = string
  description = "The ID of the Static Site. Changing this forces a new Static Site Custom Domain to be created."
}

variable "domain_name" {
  type        = string
  description = "The Domain Name which should be associated with this Static Site."
}

variable "validation_type" {
  type        = string
  default     = "cname-delegation"
  description = "cname-delegation (subdomains; CNAME must exist first) or dns-txt-token (required for apex domains)."

  validation {
    condition     = contains(["cname-delegation", "dns-txt-token"], var.validation_type)
    error_message = "validation_type must be cname-delegation or dns-txt-token."
  }
}
