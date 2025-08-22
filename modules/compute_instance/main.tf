resource "google_compute_instance" "instance_demo" {
    name        = var.instance_name
    machine_type = var.machine_type
    zone         = var.zone

    boot_disk {
        initialize_params {
            image = "debian-cloud/debian-11"
        }
    }

    network_interface {
        network = var.network
        subnetwork = var.subnetwork

        access_config {}
    }

    service_account {
        email  = var.service_account_email
        scopes = []
    }
    metadata = {
        ssh-keys = "debian:${file("~/.ssh/id_rsa.pub")}"
  }
    provisioner "file" {
        source      = "instance_info.txt"
        destination = "/tmp/instance_info.txt"
      
    }

    provisioner "remote-exec" {
        inline = [
            "echo Hello, World! > /tmp/hello.txt"
        ]
        connection {
          type = "ssh"
          user = "debian"
          host = self.network_interface[0].access_config[0].nat_ip
          private_key = file("~/.ssh/id_rsa")
        }
      
    }

    tags = ["demo"]
    labels = {
        environment = "demo"
        created_by  = "terraform"
    }
}
