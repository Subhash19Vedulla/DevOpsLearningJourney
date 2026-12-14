output "dev_catalog_dns" {
  value = module.dev_catalog.service_dns_name
}

output "prod_catalog_dns" {
  value = module.prod_catalog.service_dns_name
}

output "prod_checkout_dns" {
  value = module.prod_checkout.service_dns_name
}
