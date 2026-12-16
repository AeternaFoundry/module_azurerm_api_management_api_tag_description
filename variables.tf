variable "api_management_api_tag_descriptions" {
  description = <<EOT
Map of api_management_api_tag_descriptions, attributes below
Required:
    - api_tag_id
Optional:
    - description
    - external_documentation_description
    - external_documentation_url
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_tag_id                         = string
    description                        = optional(string)
    external_documentation_description = optional(string)
    external_documentation_url         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_api_tag_descriptions : (
        can(regex("^(/[^/]+/[^/]+)+$", v.api_tag_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

