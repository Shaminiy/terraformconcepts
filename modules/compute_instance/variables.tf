variable "instance_name" {
    description = "The name of the compute instance"
    type        = string
}
variable "machine_type" {
    description = "The machine type for the compute instance"
    type        = string
}
variable "zone" {
    description = "The zone for the compute instance"
    type        = string
}
variable "network" {
    description = "The subnetwork for the compute instance"
    type        = string
}
variable "subnetwork" {
    description = "The subnetwork for the compute instance"
    type        = string
}
variable "service_account_email" {
    description = "The email of the service account to attach to the compute instance"
    type        = string
  
}
