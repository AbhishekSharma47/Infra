module "resource_groups" {
  source          = "../../MODULES/RG"
  resource_groups = var.resource_groups
}

module "vnet" {
  depends_on       = [module.resource_groups]
  source           = "../../MODULES/VNET"
  virtual_networks = var.virtual_networks
}

module "subnets" {
  depends_on      = [module.vnet]
  source          = "../../MODULES/SUBNET"
  subnets         = var.subnets
  rg_for_vnet     = var.rg_for_vnet
  vnet_for_subnet = var.vnet_for_subnet
}

module "sqlsrv" {
  depends_on    = [module.resource_groups]
  source        = "../../MODULES/SQLSRV"
  mssql_servers = var.mssql_servers
}

module "sqldb" {
  depends_on      = [module.sqlsrv]
  source          = "../../MODULES/SQLDB"
  mssql_databases = var.mssql_databases
}

module "pip" {
  depends_on = [module.resource_groups]
  source     = "../../MODULES/PIP"
  public_ips = var.public_ips
}

module "nic" {
  depends_on         = [module.subnets, module.pip]
  source             = "../../MODULES/NIC"
  network_interfaces = var.network_interfaces
  public_ip_ids      = module.pip.public_ip_ids
}

module "nsg" {
  depends_on              = [module.nic, module.subnets]
  source                  = "../../MODULES/NSG"
  network_security_groups = var.network_security_groups
}

module "bash" {
  depends_on = [module.nic, module.nsg, module.pip]
  source     = "../../MODULES/BASTION"
  bastions = {
    for k, v in var.bastions :
    k => merge(v, {
      subnet_id    = module.subnets.subnet_ids["AzureBastionSubnet"]
      public_ip_id = module.pip.public_ip_ids["pip-bastion"]
    })
  }
}

module "linux_vm" {
  source = "../../MODULES/VM"

  linux_vms = {
    for k, v in var.linux_vms :
    k => merge(
      v,
      {
        network_interface_ids = [module.nic.nic_ids["nic-${v.name}"]]
      }
    )
  }
}

