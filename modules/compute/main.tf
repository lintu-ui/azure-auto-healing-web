variable "rg_name" {}
variable "location" {}
variable "subnet_id" {}
variable "lb_pool_id" {}
variable "lb_probe_id" {}

resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  name                = "vmss-web"
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = "Standard_B2ats_v2" 
  instances           = 2
  admin_username      = "azureuser"

  admin_password                  = "P@ssw0rd1234!" 
  disable_password_authentication = false

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  os_disk {
    storage_account_type = "Standard_LRS"
    caching              = "ReadWrite"
  }

  network_interface {
    name    = "nic"
    primary = true
    ip_configuration {
      name                                   = "internal"
      primary                                = true
      subnet_id                              = var.subnet_id
      load_balancer_backend_address_pool_ids = [var.lb_pool_id]
    }
  }

  # This connects the Scale Set health monitoring to the active LB probe
  health_probe_id = var.lb_probe_id 

  # SELF-HEALING REQUIREMENT
  automatic_instance_repair {
    enabled      = true
    grace_period = "PT30M"
  }

  user_data = base64encode(<<-EOF
              #!/bin/bash
              apt-get update
              apt-get install -y docker.io
              systemctl start docker
              docker run -d -p 80:80 nginx
              EOF
  )
}