provider "google" {
  project = "first-project"
  region = "asia-south1"
  zone = "asia-south1-a"
  }

resource "google_compute_instance" "vm_instance" {
  name = "app-vm"
  machine_type = "e2.micro"
  zone = "asia-south1-a"

  tags = "allow-ssh"
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size = "10"
      type = "pd-balanced"
      }
  }
  network_interface {
    network = "default"
    # Include an empty access_config block to assign an ephemeral public IP
    access_config {}
    }
  metadata = {
    environment = "dev"
    }
    
}
    
      
  
  
  
