resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.virtual_machines
    name                     = each.value.name
    resource_group_name      = each.value.resource_groups
    location                 = each.value.location
    size                     = each.value.size
    admin_username           = each.value.admin_username
    admin_password           = each.value.admin_password
    disable_password_authentication = each.value.disable_password_authentication
      # Automatically install and configure Nginx and SSH
  custom_data = base64encode(<<-EOF
    #cloud-config
    package_update: true
    package_upgrade: true

    packages:
      - nginx
      - openssh-server

    runcmd:
      - systemctl enable ssh
      - systemctl start ssh
      - systemctl enable nginx
      - systemctl start nginx
      - echo '<h1>Welcome to NextOps!</h1><h2>Nginx Installed Successfully</h2>' > /var/www/html/index.html
  EOF
  )
network_interface_ids = [for nic_key in each.value.network_interface_ids : var.nic_ids[nic_key]
]
    os_disk {
        caching              = each.value.os_disk.caching
        storage_account_type = each.value.os_disk.storage_account_type
    }

    source_image_reference {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku       = "22_04-lts"
  version   = "latest"
}

}