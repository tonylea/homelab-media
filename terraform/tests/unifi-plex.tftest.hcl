mock_provider "unifi" {}

variables {
  internal_zone         = "internal.example.invalid"
  load_balancer_address = "192.0.2.10"
  mac_mini_address      = "192.0.2.20"
  mac_mini_name         = "mac-mini.example.invalid"
  firewall_zone_id      = "example-zone"
  k3s_network_id        = "example-network"
}

run "each_plex_is_reached_from_the_internet_on_its_own_port" {
  command = plan

  module {
    source = "./modules/unifi-plex"
  }

  assert {
    condition = (
      unifi_port_forward.k3s.wan.port == "32400"
      && unifi_port_forward.k3s.forward.ip == "192.0.2.10"
      && unifi_port_forward.k3s.forward.port == "32400"
    )
    error_message = "external port 32400 must reach the Plex in k3s"
  }

  assert {
    condition = (
      unifi_port_forward.mac_mini.wan.port == "32401"
      && unifi_port_forward.mac_mini.forward.ip == "192.0.2.20"
      && unifi_port_forward.mac_mini.forward.port == "32400"
    )
    error_message = "external port 32401 must reach the Mac mini's Plex"
  }
}

run "k3s_reaches_only_plex_on_the_mac_mini" {
  command = plan

  module {
    source = "./modules/unifi-plex"
  }

  assert {
    condition = (
      unifi_firewall_policy.k3s_to_mac_mini.action == "ALLOW"
      && unifi_firewall_policy.k3s_to_mac_mini.protocol == "tcp"
      && unifi_firewall_policy.k3s_to_mac_mini.source.network_ids == tolist(["example-network"])
      && unifi_firewall_policy.k3s_to_mac_mini.destination.ips == tolist(["192.0.2.20"])
      && unifi_firewall_policy.k3s_to_mac_mini.destination.port == "32400"
      && unifi_firewall_policy.k3s_to_mac_mini.destination.port_matching_type == "SPECIFIC"
    )
    error_message = "the policy must open only the Mac mini's Plex port to k3s"
  }
}

run "plex2_is_an_alias_of_the_mac_mini" {
  command = plan

  module {
    source = "./modules/unifi-plex"
  }

  assert {
    condition = (
      unifi_dns_record.mac_mini.name == "plex2.internal.example.invalid"
      && unifi_dns_record.mac_mini.record_type == "CNAME"
      && unifi_dns_record.mac_mini.value == "mac-mini.example.invalid"
    )
    error_message = "plex2 must be a CNAME to the Mac mini's name"
  }
}
