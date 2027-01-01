locals {
  plex_port              = "32400"
  mac_mini_external_port = "32401"
}

resource "unifi_port_forward" "k3s" {
  name     = "Plex k3s"
  protocol = "tcp"

  wan = {
    port = local.plex_port
  }

  forward = {
    ip   = var.load_balancer_address
    port = local.plex_port
  }
}

resource "unifi_port_forward" "mac_mini" {
  name     = "Plex Mac mini"
  protocol = "tcp"

  wan = {
    port = local.mac_mini_external_port
  }

  forward = {
    ip   = var.mac_mini_address
    port = local.plex_port
  }
}

resource "unifi_firewall_policy" "k3s_to_mac_mini" {
  name                 = "ALLOW k3s to Plex Mac mini"
  action               = "ALLOW"
  protocol             = "tcp"
  create_allow_respond = true

  source = {
    zone_id         = var.firewall_zone_id
    matching_target = "NETWORK"
    network_ids     = [var.k3s_network_id]
  }

  destination = {
    zone_id            = var.firewall_zone_id
    matching_target    = "IP"
    ips                = [var.mac_mini_address]
    port               = local.plex_port
    port_matching_type = "SPECIFIC"
  }
}

resource "unifi_dns_record" "mac_mini" {
  name        = "plex2.${var.internal_zone}"
  record_type = "CNAME"
  value       = var.mac_mini_name
}
