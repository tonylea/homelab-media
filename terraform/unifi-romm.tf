module "unifi_romm" {
  source = "./modules/unifi-romm"

  firewall_zone_id     = data.unifi_firewall_zone.internal.id
  traefik_address      = local.cluster_values["load-balancer-ips-traefik-internal"]
  trimui_brick_pro_mac = local.cluster_values["iot-vlan-macs-trimui-brick-pro"]
}
