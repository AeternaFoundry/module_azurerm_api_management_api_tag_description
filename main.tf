resource "azurerm_api_management_api_tag_description" "api_management_api_tag_descriptions" {
  for_each = var.api_management_api_tag_descriptions

  api_tag_id                         = each.value.api_tag_id
  description                        = each.value.description
  external_documentation_description = each.value.external_documentation_description
  external_documentation_url         = each.value.external_documentation_url

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

