resource "vault_policy" "secrets" {
  name   = "network-monitoring-secrets"
  policy = <<-EOT
    path "auth/token/lookup-self" {
      capabilities = ["read"]
    }
    path "auth/token/renew-self" {
      capabilities = ["update"]
    }
    path "${var.applications_mount_path}/data/network-monitoring/motorola" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_kubernetes_auth_backend_role" "secrets" {
  backend                          = var.kubernetes_auth_path
  role_name                        = "network-monitoring-secrets"
  bound_service_account_names      = ["network-monitoring-secrets"]
  bound_service_account_namespaces = ["network-monitoring"]
  token_policies                   = [vault_policy.secrets.name]
  token_no_default_policy          = true
  token_ttl                        = 900
  token_max_ttl                    = 900
}
