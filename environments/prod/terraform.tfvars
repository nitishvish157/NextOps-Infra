resource_groups = {
  "rg-prod" = {
    name     = "netxops-rg-prod"
    location = "Japan West"
  }
}

storage_accounts = {
  "sa-prod" = {
    name                     = "netxopsprodsa"
    resource_groups          = "netxops-rg-prod"
    location                 = "Japan West"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

virtual_networks = {
  "vnet-prod" = {
    name            = "netxops-vnet-prod"
    resource_groups = "netxops-rg-prod"
    location        = "Japan West"
    address_space   = ["10.0.0.0/16"]
  }
}

subnets = {
  "subnet-prod" = {
    name             = "netxops-subnet-prod"
    resource_groups  = "netxops-rg-prod"
    virtual_networks = "vnet-prod"
    address_prefixes = ["10.0.0.0/24"]
  }
}

public_ip = {
  "pip-prod" = {
    name              = "netxops-pip-prod"
    resource_groups   = "netxops-rg-prod"
    location          = "Japan West"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

network_security_groups = {
  "nsg-prod" = {
    name            = "netxops-nsg-prod"
    resource_groups = "netxops-rg-prod"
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
  "nic-prod" = {
    name                    = "netxops-nic-prod"
    resource_groups         = "netxops-rg-prod"
    location                = "Japan West"
    network_security_groups = "nsg-prod"

    ip_configuration = {
      name                          = "ipconfig1"
      subnet_id                     = "subnet-prod"
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = "pip-prod"
    }
  }
}

virtual_machines = {
  "vm-prod" = {
    name                            = "netxops-vm-prod"
    resource_groups                 = "netxops-rg-prod"
    location                        = "Japan West"
    size                            = "Standard_D2s_v5"
    admin_username                  = "azureuser"
    admin_password                  = "Devopspass@2026"
    network_interface_ids           = ["nic-prod"]
    disable_password_authentication = false

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
  }
}