# This catches the value from the module and prints it to your screen
output "load_balancer_public_ip" {
  value = module.loadbalancer.public_ip
}