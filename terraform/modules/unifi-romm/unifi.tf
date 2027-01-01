resource "unifi_firewall_policy" "trimui_brick_pro_to_traefik" {
  name                 = "ALLOW TrimUI Brick Pro to internal Traefik for RomM"
  action               = "ALLOW"
  protocol             = "tcp"
  create_allow_respond = true

  source = {
    zone_id         = var.firewall_zone_id
    matching_target = "CLIENT"
    client_macs     = [var.trimui_brick_pro_mac]
  }

  destination = {
    zone_id            = var.firewall_zone_id
    matching_target    = "IP"
    ips                = [var.traefik_address]
    port               = "443"
    port_matching_type = "SPECIFIC"
  }
}
