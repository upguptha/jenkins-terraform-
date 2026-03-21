resource "google_compute_network" "tf_nwk" {
  name                    = "tf-${var.env}-vpc"
  auto_create_subnetworks = false
  }

resource "google_compute_subnetwork" "tf_subnet1" {
  name          = "tf-${var.env}-subnet1"
  ip_cidr_range = var.ws_cidr_range1 
  region        = var.ws_region1
  network       = google_compute_network.tf_nwk.id
}

resource "google_compute_subnetwork" "tf_subnet2" {
  name          = "tf-${var.env}-subnet2"
  ip_cidr_range = var.ws_cidr_range2
  region        = var.ws_region2
  network       = google_compute_network.tf_nwk.id
}

resource "google_compute_firewall" "tf_allow_all" {
  name    = "tf-${var.env}-allow-all"
  network = google_compute_network.tf_nwk.id

  allow {
    protocol = "all"
  }
  direction = var.ws_direction
  source_ranges = var.ws_source_range
}

resource "google_compute_instance" "tf_vm" {
  count = var.ws_count
  name         = "tf-${var.env}-vm-${count.index}"
  machine_type = var.ws_machine_type
  zone         = var.ws_availability_zone

  boot_disk {
    initialize_params {
      image = var.ws_image
      labels = {
        my_label = var.ws_label
      }
    }
  }

  network_interface {
    network = google_compute_network.tf_nwk.id
    subnetwork = google_compute_subnetwork.tf_subnet1.id 
    access_config {
      // Ephemeral public IP
    }
  }
  }
