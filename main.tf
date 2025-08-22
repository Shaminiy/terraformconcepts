#$env:GOOGLE_APPLICATION_CREDENTIALS="C:\Users\hr430\Documents\Git\terraform\gcp-account.json"
provider "google" {
    project = var.project_id
    region  = var.region
    # credentials = file("gcp-account.json")
}

#-------network resource-------
resource "google_compute_network" "vpc_network_demo" {
    name                    = var.network_name
    auto_create_subnetworks = false
}


resource "google_compute_subnetwork" "vpc_subnet_demo" {
    name          =  "${var.network_name}-subnet"
    region        = var.region
    network       = google_compute_network.vpc_network_demo.id
    ip_cidr_range = local.subnet_cidr
}

#-----storage bucket-------
resource "google_storage_bucket" "terraform_bucket_demo" {
    name = var.bucket_name
    location = local.bucket_location
    versioning {
        enabled = true
    }
    depends_on = [ google_compute_network.vpc_network_demo ]  
}

#-----data source for service account email-------
data "google_service_account" "terraform_service_account" {
    account_id = "terraform-service-account"
    project    = var.project_id
}

#-----firewall rule for SSH access-------
resource "google_compute_firewall" "allow_ssh" {
    name    = "allow-ssh-from-anywhere"
    network = google_compute_network.vpc_network_demo.name

    allow {
        protocol = "tcp"
        ports    = ["22"]
    }

    source_ranges = ["0.0.0.0/0"]
    target_tags   = ["demo"]
    direction     = "INGRESS"
    priority      = 1000
    description   = "Allow SSH from anywhere"
}

#-----module for gce instance-------
module "compute_instance_demo" {
    source = "./modules/compute_instance"
    instance_name = var.instance_name
    machine_type = var.machine_type
    zone = var.zone
    network = google_compute_network.vpc_network_demo.self_link
    subnetwork = google_compute_subnetwork.vpc_subnet_demo.self_link
    service_account_email = data.google_service_account.terraform_service_account.email

}

#-----null resource for local-exec provisioner-------
resource "null_resource" "example" {
    triggers = {
      run_id = timestamp()
    }
    provisioner "local-exec" {
        command = "echo Instance is created with external IP ${var.instance_name} >> instance_info.txt " 
    }
  
}

