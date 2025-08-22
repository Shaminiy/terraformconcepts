output "bucket_url" {
  value = google_storage_bucket.terraform_bucket_demo.url
}
output "vpc_network_id" {
    value = google_compute_network.vpc_network_demo.id
  
}
output "vm_external_ip" {
    value = module.compute_instance_demo.external_ip
}
output "service_account_email" {
    value = data.google_service_account.terraform_service_account.email
}