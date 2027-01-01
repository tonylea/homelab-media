provider "onepassword" {
  service_account_token = var.op_service_account_token
}

provider "unifi" {
  api_url = "https://unifi.${local.internal_zone}"
  api_key = ephemeral.onepassword_item.unifi_terraform_key.credential
}
