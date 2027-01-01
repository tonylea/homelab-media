variable "firewall_zone_id" {
  description = "ID of the firewall zone that holds both the TrimUI Brick Pro and k3s"
  type        = string
}

variable "traefik_address" {
  description = "Load balancer address of the internal Traefik, which serves RomM"
  type        = string
}

variable "trimui_brick_pro_mac" {
  description = "MAC address of the TrimUI Brick Pro's Wi-Fi"
  type        = string

  validation {
    condition     = can(regex("^([0-9a-f]{2}:){5}[0-9a-f]{2}$", var.trimui_brick_pro_mac))
    error_message = "trimui_brick_pro_mac must be six lowercase hex pairs separated by colons."
  }
}
