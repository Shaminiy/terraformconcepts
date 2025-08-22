variable "project_id" {
    description = "The ID of the Google Cloud project"
    type       = string
}
variable "region" {
    description = "The region for Google Cloud resources"
    type        = string
    default = "us-central1"
}
variable "network_name" {
    description = "name of the VPC network"
    type        = string
}
variable "bucket_name" {
    description = "name of the bucket"
    type        = string
    default = "terraform-bucket-demo_sham"
}
variable "instance_name" {
    description = "The name of the compute instance"
    type        = string
  
}
variable "machine_type" {
    description = "The machine type for the compute instance"
    type        = string
    default     = "e2-medium"
}
variable "zone" {
    description = "The zone for the compute instance"
    type        = string
    default     = "us-central1-a"
}