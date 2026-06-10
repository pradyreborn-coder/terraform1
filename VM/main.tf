resource "azurerm_network_interface" "nic-prady" {
  name                = var.NIC_NAME
  location            = azurerm_resource_group.rg-prady.location
  resource_group_name = azurerm_resource_group.rg-prady.name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = azurerm_subnet.subnet-prady.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_virtual_machine" "vm-prady" {
  name                  = var.VM_NAME
  location              = azurerm_resource_group.rg-prady.location
  resource_group_name   = azurerm_resource_group.rg-prady.name
  network_interface_ids = [azurerm_network_interface.nic-prady.id]
  vm_size               = "Standard_DS1_v2"

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  # delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = "prady"
    admin_password = "Admin$12345"
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = "staging"
  }
}