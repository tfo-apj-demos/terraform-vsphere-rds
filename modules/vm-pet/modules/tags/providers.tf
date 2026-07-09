terraform {
  required_providers {
    vsphere = {
      # Explicitly bind the tags submodule's `vsphere` local name to vmware/vsphere.
      # Without this, `vsphere_tag*` data sources default the undeclared `vsphere`
      # name to the hashicorp/ namespace and fall through to the static
      # VSPHERE_PASSWORD env var instead of inheriting the root's Vault-wired
      # vmware/vsphere provider. (This is the single fix that 2.0.2 also made.)
      source  = "vmware/vsphere"
      version = "~> 2"
    }
  }
}
