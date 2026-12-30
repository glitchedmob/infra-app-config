module "headscale" {
  source = "./modules/headscale"
}

module "uptime_kuma" {
  source = "./modules/uptime-kuma"

  uptimekuma_endpoint = var.uptimekuma_endpoint
  proxmox_nodes       = ["x86-node-01", "x86-node-02"]
}

module "openbao" {
  source = "./modules/openbao"
}

module "zitadel" {
  source = "./modules/zitadel"
}

# Retained backup encryption password only; the application has been retired.
module "tandoor" {
  source = "./modules/tandoor"

  applications_mount_path = module.openbao.applications_mount_path
}

module "mealie" {
  source = "./modules/mealie"

  applications_mount_path = module.openbao.applications_mount_path
  kubernetes_auth_path    = module.openbao.kubernetes_auth_path
  zitadel_domain          = var.zitadel_domain
}

module "isp_monitoring" {
  source = "./modules/isp-monitoring"

  applications_mount_path = module.openbao.applications_mount_path
  kubernetes_auth_path    = module.openbao.kubernetes_auth_path
}

module "network_monitoring" {
  source = "./modules/network-monitoring"

  applications_mount_path = module.openbao.applications_mount_path
  kubernetes_auth_path    = module.openbao.kubernetes_auth_path
}

module "sparky" {
  source = "./modules/sparky"

  applications_mount_path = module.openbao.applications_mount_path
  kubernetes_auth_path    = module.openbao.kubernetes_auth_path
  zitadel_domain          = var.zitadel_domain
}

module "mcphub" {
  source = "./modules/mcphub"

  applications_mount_path = module.openbao.applications_mount_path
  kubernetes_auth_path    = module.openbao.kubernetes_auth_path
  zitadel_domain          = var.zitadel_domain
}

module "erpnext" {
  source = "./modules/erpnext"

  applications_mount_path = module.openbao.applications_mount_path
  kubernetes_auth_path    = module.openbao.kubernetes_auth_path
  zitadel_domain          = var.zitadel_domain
}
