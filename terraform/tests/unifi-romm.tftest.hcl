mock_provider "unifi" {}

variables {
  firewall_zone_id     = "example-zone"
  traefik_address      = "192.0.2.30"
  trimui_brick_pro_mac = "00:00:5e:00:53:01"
}

run "only_the_brick_reaches_only_https_on_traefik" {
  command = plan

  module {
    source = "./modules/unifi-romm"
  }

  assert {
    condition = (
      unifi_firewall_policy.trimui_brick_pro_to_traefik.action == "ALLOW"
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.protocol == "tcp"
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.source.matching_target == "CLIENT"
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.source.client_macs == tolist(["00:00:5e:00:53:01"])
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.destination.matching_target == "IP"
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.destination.ips == tolist(["192.0.2.30"])
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.destination.port == "443"
      && unifi_firewall_policy.trimui_brick_pro_to_traefik.destination.port_matching_type == "SPECIFIC"
    )
    error_message = "the policy must open only Traefik's HTTPS port, and only to the Brick"
  }

  assert {
    condition     = unifi_firewall_policy.trimui_brick_pro_to_traefik.create_allow_respond
    error_message = "Traefik's replies must be let back to the Brick"
  }
}

run "a_mac_unifi_would_rewrite_is_rejected" {
  command = plan

  module {
    source = "./modules/unifi-romm"
  }

  variables {
    trimui_brick_pro_mac = "00-00-5E-00-53-01"
  }

  expect_failures = [var.trimui_brick_pro_mac]
}
