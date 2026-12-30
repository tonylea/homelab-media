variable "internal_zone" {
  description = "DNS zone the homelab's internal names are in"
  type        = string
}

variable "load_balancer_address" {
  description = "Load balancer address of the Plex that runs in k3s"
  type        = string
}

variable "mac_mini_address" {
  description = "Address of the Mac mini that runs the second Plex"
  type        = string
}

variable "mac_mini_name" {
  description = "DNS name of the Mac mini that runs the second Plex"
  type        = string
}

variable "firewall_zone_id" {
  description = "ID of the firewall zone that holds both k3s and the Mac mini"
  type        = string
}

variable "k3s_network_id" {
  description = "ID of the network the k3s nodes are on"
  type        = string
}
