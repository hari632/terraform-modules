output "vpc_id" {
  value = module.dev_infrastructure.vpc_id
}

output "subnet_id" {
  value = module.dev_infrastructure.subnet_id
}

output "security_group_id" {
  value = module.dev_infrastructure.security_group_id
}

output "instance_id" {
  value = module.dev_infrastructure.instance_id
}

output "public_ip" {
  value = module.dev_infrastructure.public_ip
}