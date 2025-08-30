############################# VRF #################################

resource "nxos_vrf" "VCC-PBX-TEST" {
  name        = "VCC-PBX-TEST"
  description = "VCC-PBX-TEST"
}

resource "nxos_vrf_address_family" "VCC-PBX-TEST_addr_fam" {
  vrf            = nxos_vrf.VCC-PBX-TEST.name
  address_family = "ipv4-ucast"
}


############################# Loopback #################################

resource "nxos_loopback_interface" "lo2" {
  interface_id = "lo2"
  admin_state  = "up"
  description  = ""
}

resource "nxos_loopback_interface_vrf" "lo0_vrf" {
  interface_id = nxos_loopback_interface.lo2.interface_id
  vrf_dn       = "sys/inst-VCC-PBX-TEST"
}

resource "nxos_ipv4_interface_address" "lo2_ipv4" {
  vrf          = nxos_vrf.VCC-PBX-TEST.name
  interface_id = nxos_loopback_interface.lo2.interface_id
  address      = "10.213.255.37/32"
  type         = "primary"
}


############################## SUBIF #################################

resource "nxos_subinterface" "eth1_6_508" {
  interface_id = "eth1/6.508"
  admin_state  = "up"
  description  = "P2P_ar1.stage.sglab_VCC-PBX-TEST"
  encap        = "vlan-1508"
  medium       = "broadcast"
  mtu          = 1500
}

resource "nxos_subinterface_vrf" "eth1_6_508_vrf" {
  interface_id = nxos_subinterface.eth1_6_508.interface_id
  vrf_dn       = "sys/inst-VCC-PBX-TEST"
}

resource "nxos_ipv4_interface_address" "eth1_6_508_ipv4" {
  vrf          = nxos_vrf.VCC-PBX-TEST.name
  interface_id = nxos_subinterface.eth1_6_508.interface_id
  address      = "10.213.254.177/31"
  type         = "primary"
}

resource "nxos_subinterface" "eth1_1_342" {
  interface_id = "eth1/1.342"
  admin_state  = "up"
  description  = "P2P_MSG-N9K-MAR-CORE-01_E1/20.342"
  encap        = "vlan-3042"
  medium       = "broadcast"
  mtu          = 1500
}

resource "nxos_subinterface_vrf" "eth1_1_342_vrf" {
  interface_id = nxos_subinterface.eth1_1_342.interface_id
  vrf_dn       = "sys/inst-VCC-PBX-TEST"
}

resource "nxos_ipv4_interface_address" "eth1_1_342_ipv4" {
  vrf          = nxos_vrf.VCC-PBX-TEST.name
  interface_id = nxos_subinterface.eth1_1_342.interface_id
  address      = "10.72.254.178/30"
  type         = "primary"
}

resource "nxos_subinterface" "eth1_2_342" {
  interface_id = "eth1/2.342"
  admin_state  = "up"
  description  = "P2P_MSG-N9K-TER-CORE-01_E1/20.342"
  encap        = "vlan-3042"
  medium       = "broadcast"
  mtu          = 1500
}

resource "nxos_subinterface_vrf" "eth1_2_342_vrf" {
  interface_id = nxos_subinterface.eth1_2_342.interface_id
  vrf_dn       = "sys/inst-VCC-PBX-TEST"
}

resource "nxos_ipv4_interface_address" "eth1_2_342_ipv4" {
  vrf          = nxos_vrf.VCC-PBX-TEST.name
  interface_id = nxos_subinterface.eth1_2_342.interface_id
  address      = "10.72.254.182/30"
  type         = "primary"
}


############################## PREFIX/ROUTEMAP #################################

resource "nxos_ipv4_prefix_list_rule" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST" {
  name = "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST"
}

resource "nxos_ipv4_prefix_list_rule_entry" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_rule5" {
  rule_name  = nxos_ipv4_prefix_list_rule.BGP-FROM-PE-BB_VRF_VCC-PBX-TEST.name
  order      = 5
  action     = "permit"
  criteria   = "exact"
  prefix     = "10.148.252.0/27"
  from_range = 0
  to_range   = 0
}

resource "nxos_ipv4_prefix_list_rule_entry" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_rule10" {
  rule_name  = nxos_ipv4_prefix_list_rule.BGP-FROM-PE-BB_VRF_VCC-PBX-TEST.name
  order      = 10
  action     = "permit"
  criteria   = "exact"
  prefix     = "10.148.252.32/27"
  from_range = 0
  to_range   = 0
}

resource "nxos_route_map_rule" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map" {
  name = "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map"
}

resource "nxos_route_map_rule_entry" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map_permit_10" {
  rule_name = nxos_route_map_rule.BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map.name
  order     = 10
  action    = "permit"
}

resource "nxos_route_map_rule_entry_match_route" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map_permit_10_match" {
  rule_name = nxos_route_map_rule_entry.BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map_permit_10.rule_name
  order     = 10
}

resource "nxos_route_map_rule_entry_match_route_prefix_list" "BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map_permit_10_rule_1_match_prefix" {
  rule_name      = nxos_route_map_rule_entry_match_route.BGP-FROM-PE-BB_VRF_VCC-PBX-TEST_map_permit_10_match.rule_name
  order          = 10
  prefix_list_dn = "sys/rpm/pfxlistv4-[BGP-FROM-PE-BB_VRF_VCC-PBX-TEST]"
}

resource "nxos_ipv4_prefix_list_rule" "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_prefix" {
  name = "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_prefix"
}

resource "nxos_ipv4_prefix_list_rule_entry" "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_prefix_rule5" {
  rule_name  = nxos_ipv4_prefix_list_rule.BGP-TO-PE-BB_VRF_VCC-PBX-TEST_prefix.name
  order      = 5
  action     = "permit"
  criteria   = "exact"
  prefix     = "10.73.16.0/24"
  from_range = 0
  to_range   = 0
}

resource "nxos_route_map_rule" "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map" {
  name = "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map"
}

resource "nxos_route_map_rule_entry" "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map_permit_10" {
  rule_name = nxos_route_map_rule.BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map.name
  order     = 10
  action    = "permit"
}

resource "nxos_route_map_rule_entry_match_route" "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map_permit_10_match" {
  rule_name = nxos_route_map_rule_entry.BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map_permit_10.rule_name
  order     = 10
}

resource "nxos_route_map_rule_entry_match_route_prefix_list" "BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map_permit_10_match_prefix" {
  rule_name      = nxos_route_map_rule_entry_match_route.BGP-TO-PE-BB_VRF_VCC-PBX-TEST_map_permit_10_match.rule_name
  order          = 10
  prefix_list_dn = "sys/rpm/pfxlistv4-[BGP-TO-PE-BB_VRF_VCC-PBX-TEST_prefix]"
}


############################## BGP #################################

resource "nxos_bgp" "BGP_on" {
  admin_state = "enabled"
}

resource "nxos_bgp_instance" "bgp_4203000101" {
  admin_state             = nxos_bgp.BGP_on.admin_state
  asn                     = "4203000101"
}

resource "nxos_bgp_vrf" "bgp_4203000101_vrf_VCC-PBX-TEST" {
  asn       = nxos_bgp_instance.bgp_4203000101.asn
  name      = nxos_vrf.VCC-PBX-TEST.name
  router_id = "10.213.255.37"
}

resource "nxos_bgp_route_control" "bgp_4203000101_vrf_VCC-PBX-TEST_control" {
  asn                  = nxos_bgp_vrf.bgp_4203000101_vrf_VCC-PBX-TEST.asn
  vrf                  = nxos_vrf.VCC-PBX-TEST.name
  log_neighbor_changes = "enabled"
}

resource "nxos_bgp_address_family" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family" {
  asn                          = nxos_bgp_vrf.bgp_4203000101_vrf_VCC-PBX-TEST.asn
  vrf                          = nxos_vrf.VCC-PBX-TEST.name
  address_family               = "ipv4-ucast"
}

resource "nxos_bgp_peer" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01" {
  asn              = nxos_bgp_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family.asn
  vrf              = nxos_vrf.VCC-PBX-TEST.name
  address          = "10.72.254.181"
  remote_asn       = "4203000101"
  description      = "iBGP to MSG-N9K-TER-CORE-01"
}

resource "nxos_bgp_peer_address_family" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01_address_family" {
  asn                     = nxos_bgp_peer.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01.asn
  vrf                     = nxos_vrf.VCC-PBX-TEST.name
  address                 = nxos_bgp_peer.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01.address
  address_family          = "ipv4-ucast"
  control                 = "nh-self"
  send_community_extended = "disabled"
  send_community_standard = "enabled"
}

resource "nxos_bgp_peer_address_family_route_control" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01_address_family_route_control_out" {
  asn            = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01_address_family.asn
  vrf            = nxos_vrf.VCC-PBX-TEST.name
  address        = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-TER-CORE-01_address_family.address
  address_family = "ipv4-ucast"
  direction      = "out"
  route_map_name = "BGP-TO-MSG-N9K-TER-CORE-01_map"
}

resource "nxos_bgp_peer" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01" {
  asn              = nxos_bgp_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family.asn
  vrf              = nxos_vrf.VCC-PBX-TEST.name
  address          = "10.72.254.177"
  remote_asn       = "4203000101"
  description      = "iBGP to MSG-N9K-MAR-CORE-01"
}

resource "nxos_bgp_peer_address_family" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01_address_family" {
  asn                     = nxos_bgp_peer.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01.asn
  vrf                     = nxos_vrf.VCC-PBX-TEST.name
  address                 = nxos_bgp_peer.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01.address
  address_family          = "ipv4-ucast"
  control                 = "nh-self"
  send_community_extended = "disabled"
  send_community_standard = "enabled"
}

resource "nxos_bgp_peer_address_family_route_control" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01_address_family_route_control_out" {
  asn            = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01_address_family.asn
  vrf            = nxos_vrf.VCC-PBX-TEST.name
  address        = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_MSG-N9K-MAR-CORE-01_address_family.address
  address_family = "ipv4-ucast"
  direction      = "out"
  route_map_name = "BGP-TO-MSG-N9K-MAR-CORE-01_map"
}

resource "nxos_bgp_peer" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1" {
  asn              = nxos_bgp_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family.asn
  vrf              = nxos_vrf.VCC-PBX-TEST.name
  address          = "10.213.254.176"
  remote_asn       = "4203000101"
  description      = "iBGP to PE_BB_ar1"
}

resource "nxos_bgp_peer_address_family" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family" {
  asn                     = nxos_bgp_peer.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1.asn
  vrf                     = nxos_vrf.VCC-PBX-TEST.name
  address                 = nxos_bgp_peer.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1.address
  address_family          = "ipv4-ucast"
  control                 = ""
  send_community_extended = "disabled"
  send_community_standard = "enabled"
}

resource "nxos_bgp_peer_address_family_route_control" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family_route_control_out" {
  asn            = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family.asn
  vrf            = nxos_vrf.VCC-PBX-TEST.name
  address        = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family.address
  address_family = "ipv4-ucast"
  direction      = "out"
  route_map_name = "DENY_ALL_map"
}

resource "nxos_bgp_peer_address_family_route_control" "bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family_route_control_in" {
  asn            = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family.asn
  vrf            = nxos_vrf.VCC-PBX-TEST.name
  address        = nxos_bgp_peer_address_family.bgp_4203000101_vrf_VCC-PBX-TEST_address_family_peer_PE_BB_ar1_address_family.address
  address_family = "ipv4-ucast"
  direction      = "in"
  route_map_name = "DENY_ALL_map"
}
