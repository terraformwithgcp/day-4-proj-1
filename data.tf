# data "google_storage_bucket" "storage1" {
#     name = "manual-bucket-himanshu"
  
# }

# output "bucket-url" {
  
#   value = data.google_storage_bucket.storage1.url
# }

# data "google_compute_zones" "list-of-zones" {
#     region = var.region  
# }
# output "listofzones" {
#     value = data.google_compute_zones.list-of-zones.names
  
# }