output "external_ip" {
  value = google_compute_instance.instance_demo.network_interface[0].access_config[0].nat_ip
  
}