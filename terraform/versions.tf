terraform {
  required_version = "~> 1.11.0"

  required_providers {
    onepassword = {
      source  = "1Password/onepassword"
      version = "~> 3.4.0"
    }
    unifi = {
      source  = "ubiquiti-community/unifi"
      version = "~> 0.65.0"
    }
  }
}
