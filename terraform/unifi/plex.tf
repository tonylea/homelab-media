data "unifi_firewall_zone" "internal" {
  name = "Internal"
}

data "unifi_network" "k3s" {
  name = "V30 Compute Services - k3s & LLM"
}

module "plex" {
  source = "./modules/plex"

  internal_zone         = "internal.${local.cluster_values["base-domain"]}"
  load_balancer_address = local.cluster_values["load-balancer-ips-plex"]
  mac_mini_address      = local.cluster_values["hosts-mac-mini"]
  mac_mini_name         = local.cluster_values["hosts-mac-mini-name"]
  firewall_zone_id      = data.unifi_firewall_zone.internal.id
  k3s_network_id        = data.unifi_network.k3s.id
}
