resource_groups = {
  "rg-dev" = {
    name     = "netxops-rg-dev"
    location = "Japan West"
  }
}

storage_accounts = {
  "sa-dev" = {
    name                     = "netxopsdevsa"
    resource_groups          = "netxops-rg-dev"
    location                 = "Japan West"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

virtual_networks = {
  "vnet-dev" = {
    name            = "netxops-vnet-dev"
    resource_groups = "netxops-rg-dev"
    location        = "Japan West"
    address_space   = ["10.0.0.0/16"]
  }
}

subnets = {
  "subnet-dev" = {
    name             = "netxops-subnet-dev"
    resource_groups  = "netxops-rg-dev"
    virtual_networks = "vnet-dev"
    address_prefixes = ["10.0.0.0/24"]
  }
}

public_ip = {
  "pip-dev" = {
    name              = "netxops-pip-dev"
    resource_groups   = "netxops-rg-dev"
    location          = "Japan West"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

network_security_groups = {
  "nsg-dev" = {
    name            = "netxops-nsg-dev"
    resource_groups = "netxops-rg-dev"
    location        = "Japan West"

    security_rules = [
          {
        name                       = "Allow-SSH"
        priority                   = 101
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTPS"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}


network_interfaces = {
  "nic-dev" = {
    name                    = "netxops-nic-dev"
    resource_groups         = "netxops-rg-dev"
    location                = "Japan West"
    network_security_groups = "nsg-dev"

    ip_configuration = {
      name                          = "ipconfig1"
      subnet_id                     = "subnet-dev"
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = "pip-dev"
    }
  }
}

virtual_machines = {
  "vm-dev" = {
    name                            = "netxops-vm-dev"
    resource_groups                 = "netxops-rg-dev"
    location                        = "Japan West"
    size                            = "Standard_D2s_v5"
    admin_username                  = "azureuser"
    admin_password                  = "Devopspass@2026"
    network_interface_ids           = ["nic-dev"]
    disable_password_authentication = false

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
  }
}