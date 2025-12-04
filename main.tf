resource "google_compute_disk" "disk1" {
 name  = "cloudlabs19-ssd-disk1"
 type  = "pd-ssd"
 zone  = "us-central1-a"
 size  = 20
 image = var.os-name
}



resource "google_compute_instance" "vm1" {
 name         = var.vm-name
 machine_type = var.vm-type
 zone         = var.vm-zone
 tags = ["http-server"]


 metadata_startup_script = file("script.sh")
 boot_disk {
   source = google_compute_disk.disk1.id
 }


 // Local SSD disk
 network_interface {
   network = var.network-name


   access_config {
     // Ephemeral public IP
   }
 }
}
resource "google_compute_firewall" "http-firewall-rule" {
  name    = "http-firewall-rule"
  network = var.network-name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
  target_tags = [ "http-server" ]

  source_ranges = ["0.0.0.0/0"]
  
}

resource "time_sleep" "sleep1" {
  depends_on = [google_compute_instance.vm1, google_compute_disk.disk1]
  create_duration = "120s"
  
}



resource "google_compute_snapshot" "snap1" {
    name        = "cloudlabs19-snapshot1"
    source_disk = google_compute_disk.disk1.id
    zone        = "us-central1-a"
    depends_on = [ time_sleep.sleep1 ]
  
}

resource "google_compute_image" "custom-image" {
  name = "mycustom-app"
  source_snapshot = google_compute_snapshot.snap1.id
  
}







# 



# resource "google_compute_attached_disk" "attach1" {
#     instance = google_compute_instance.vm1.id
#     disk     = "${google_compute_disk.disk1.id}"

# }
# resource "google_storage_bucket" "st1" {
#     name     = "${var.project-id}-${google_compute_instance.vm1.name}-${google_compute_disk.disk1.size}-bucket"
#     location = "US"
  
# }




# resource "google_bigquery_dataset" "bgdata1" {
#  dataset_id = "cloudlabs19_bigquery_dataset"
#  location   = "US"
#  depends_on = [ google_compute_instance.vm1 ]
#  }
