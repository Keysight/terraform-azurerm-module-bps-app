include "provider" {
	path = find_in_parent_folders("provider.hcl")
}

terraform {
	source = "../.."
}

locals {
	Eth0SubnetId = "example-subnet-id"
	ResourceGroupName = "example-rg-name"
	SshKeyName= "example-key-name"
}

inputs = {
	Eth0SubnetId = local.Eth0SubnetId
	ResourceGroupName = local.ResourceGroupName
	SshKeyName = local.SshKeyName
}
