terraform {
  backend "gcs" {
    bucket  = "terraform_state_bucket_demo_sham"
    prefix  = "terraform/state"
    
  }
}