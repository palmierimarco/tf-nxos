resource "nxos_rest" "peer_MSG-N9K-TER-CORE-01_address_family_ipv4_option" {
  dn         = "sys/bgp/inst/dom-[VCC-PBX-TEST]/peer-[10.72.254.181]/af-[ipv4-ucast]"
  class_name = "bgpPeerAf"
  content = {
    softReconfigBackup = "inbound"
  }
}

resource "nxos_rest" "peer_MSG-N9K-MAR-CORE-01_address_family_ipv4_option" {
  dn         = "sys/bgp/inst/dom-[VCC-PBX-TEST]/peer-[10.72.254.177]/af-[ipv4-ucast]"
  class_name = "bgpPeerAf"
  content = {
    softReconfigBackup = "inbound"
  }
}

resource "nxos_rest" "peer_PE-BB_ar1_address_family_ipv4_option" {
  dn         = "sys/bgp/inst/dom-[VCC-PBX-TEST]/peer-[10.213.254.176]/af-[ipv4-ucast]"
  class_name = "bgpPeerAf"
  content = {
    softReconfigBackup = "inbound"
  }
}
