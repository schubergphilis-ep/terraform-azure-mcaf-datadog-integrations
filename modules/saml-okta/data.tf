data "datadog_organization_settings" "organization" {}

data "datadog_roles" "all" {}

# data "azuread_group" "sso_groups" {
#   for_each     = var.saml_assigned_groups
#   display_name = each.key
# }