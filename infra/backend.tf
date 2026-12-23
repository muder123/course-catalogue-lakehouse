terraform {
  backend "s3" {
    bucket       = "course-catalogue-lakehouse-146653284007-tfstate"
    key          = "infra/terraform.tfstate"
    region       = "ap-southeast-2"
    profile      = "lakehouse"
    encrypt      = true
    use_lockfile = true # S3-native locking: only one apply at a time
  }
}