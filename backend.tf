terraform {
  backend "gcs" {
    bucket = "dev-bucket"
    prefix = "terraform/state/dev"
  }
}
