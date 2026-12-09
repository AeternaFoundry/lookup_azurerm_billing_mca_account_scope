variable "billing_mca_account_scope_lookup" {
  description = <<EOT
Map of billing_mca_account_scope_lookup, attributes below
Required:
    - billing_account_name
    - billing_profile_name
    - invoice_section_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    billing_account_name = string
    billing_profile_name = string
    invoice_section_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.billing_mca_account_scope_lookup : (
        length(v.billing_account_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.billing_mca_account_scope_lookup : (
        length(v.billing_profile_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.billing_mca_account_scope_lookup : (
        length(v.invoice_section_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

