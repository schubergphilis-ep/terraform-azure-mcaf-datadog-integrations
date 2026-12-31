module "saml_configuration" {
  source = "./modules/saml-${var.saml_provider}"
  owners = var.owners
  datadog_url = var.datadog_url
  datadog_tenant_name = var.datadog_integration_azure_config.tenant_name
  saml_notification_email_addresses = var.saml_notification_email_addresses
  saml_assigned_groups = var.saml_assigned_groups
}

resource "datadog_organization_settings" "organization" {
  name = var.datadog_organization_name
  settings {
    saml {
      enabled = true
    }
    saml_strict_mode {
      enabled = false
    }
    saml_idp_initiated_login {
      enabled = true
    }
    saml_autocreate_users_domains {
      enabled = true
      domains = var.saml_autocreate_users_domains
    }
    private_widget_share        = false
    saml_autocreate_access_role = var.saml_autocreate_access_role
  }
  depends_on = [module.saml_configuration]
}