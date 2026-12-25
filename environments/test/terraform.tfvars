resource_groups = {
  "rg-test" = {
    name     = "netxops-rg-test"
    location = "Japan West"
  }
}

storage_accounts = {
  "sa-test" = {
    name                     = "netxops-testsa"
    resource_groups          = "netxops-rg-test"
    location                 = "Japan West"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

virtual_networks = {
  "vnet-test" = {
    name            = "netxops-vnet-test"
    resource_groups = "netxops-rg-test"
    location        = "Japan West"
    address_space   = ["10.0.0.0/16"]
  }
}

subnets = {
  "subnet-test" = {
    name             = "netxops-subnet-test"
    resource_groups  = "netxops-rg-test"
    virtual_networks = "vnet-test"
    address_prefixes = ["10.0.0.0/24"]
  }
}

public_ip = {
  "pip-test" = {
    name              = "netxops-pip-test"
    resource_groups   = "netxops-rg-test"
    location          = "Japan West"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

network_security_groups = {
  "nsg-test" = {
    name            = "netxops-nsg-test"
    resource_groups = "netxops-rg-test"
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
  "nic-test" = {
    name                    = "netxops-nic-test"
    resource_groups         = "netxops-rg-test"
    location                = "Japan West"
    network_security_groups = "nsg-test"

    ip_configuration = {
      name                          = "ipconfig1"
      subnet_id                     = "subnet-test"
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = "pip-test"
    }
  }
}

virtual_machines = {
  "vm-test" = {
    name                            = "netxops-vm-test"
    resource_groups                 = "netxops-rg-test"
    location                        = "Japan West"
    size                            = "Standard_D2s_v5"
    admin_username                  = "azureuser"
    admin_password                  = "Devopspass@2026"
    network_interface_ids           = ["nic-test"]
    disable_password_authentication = false

    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
  }
}