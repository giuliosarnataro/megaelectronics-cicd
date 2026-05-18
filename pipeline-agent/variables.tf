
variable "network_cidr" {
	description = "CIDR block for the main network."
	type        = string
}

variable "network_subnet_cidr" {
	description = "CIDR block for the subnet."
	type        = string
}

variable "allowed_ssh_ip" {
	description = "List of IPs allowed to access via SSH and Kubernetes API."
	type        = list(string)
}

variable "agent_name" {
	description = "Name of the cluster and agent."
	type        = string
}

variable "server_type" {
	description = "Type of Hetzner server to use."
	type        = string
}

variable "location" {
	description = "Hetzner location for the server."
	type        = string
}

variable "organization" {
	description = "Azure DevOps organization name."
	type        = string
}

variable "pat_token" {
	description = "Azure DevOps Personal Access Token."
	type        = string
	sensitive   = true
}

variable "hcloud_token" {
    description = "Hetzner Cloud API token."
    type        = string
    sensitive   = true
}