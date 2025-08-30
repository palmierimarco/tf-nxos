terraform {
  required_providers {
    nxos = {
      source = "CiscoDevNet/nxos"
      version = "0.5.0"
    }
  }
}

provider "nxos" {
  username = var.user.username
  password = var.user.password
  url = var.nxos.url
}
