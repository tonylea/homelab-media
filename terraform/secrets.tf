data "onepassword_vault" "homelab" {
  name = "Homelab"
}

ephemeral "onepassword_item" "unifi_terraform_key" {
  vault = data.onepassword_vault.homelab.uuid
  title = "unifi-terraform-key"
}
