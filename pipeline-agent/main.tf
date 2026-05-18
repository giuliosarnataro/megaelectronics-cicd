resource "hcloud_network" "net" {
  name     = "gsar-net"
  ip_range = var.network_cidr
}

resource "hcloud_network_subnet" "subnet" {
  network_id   = hcloud_network.net.id
  type         = "cloud"
  network_zone = "eu-central"
  ip_range     = var.network_subnet_cidr
  depends_on = [
    hcloud_network.net
  ]
}

resource "hcloud_firewall" "firewall" {
  name = "gsar-firewall"

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "22"
    source_ips = var.allowed_ssh_ip
  }
  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "6443"
    source_ips = var.allowed_ssh_ip
  }

  rule {
    direction  = "in"
    protocol   = "icmp"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "1-65535"
    source_ips = [var.network_cidr]
  }

  rule {
    direction  = "in"
    protocol   = "udp"
    port       = "1-65535"
    source_ips = [var.network_cidr]
  }

  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "80"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "443"
    source_ips = ["0.0.0.0/0", "::/0"]
  }
  depends_on = [
    hcloud_network.net
  ]
}

resource "hcloud_ssh_key" "master" {
  name       = "my_ssh_key"
  public_key = tls_private_key.this.public_key_openssh
}

resource "hcloud_server" "agent" {
  name        = "${var.agent_name}-agent"
  server_type = var.server_type
  image       = "ubuntu-24.04"
  location    = var.location
  ssh_keys    = [hcloud_ssh_key.master.id]

  firewall_ids = [hcloud_firewall.firewall.id]

  network {
    network_id = hcloud_network.net.id
    ip         = cidrhost(var.network_subnet_cidr, 10)
  }
}

resource "null_resource" "ready_and_kubeconfig" {
  depends_on = [hcloud_server.agent]

  provisioner "remote-exec" {
    inline = [
      "sudo apt install azure-cli -y",
      "curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash",
      "sudo apt-get update && sudo apt-get install --only-upgrade -y azure-cli",
      "sudo apt install unzip zip -y",
      "mkdir agent && cd agent",
      "wget https://download.agent.dev.azure.com/agent/4.273.0/vsts-agent-linux-x64-4.273.0.tar.gz",
      "tar zxvf vsts-agent-linux-x64-4.273.0.tar.gz",
      "export AGENT_ALLOW_RUNASROOT=1",
      "./config.sh --unattended --url https://dev.azure.com/${var.organization} --auth pat --token ${var.pat_token} --pool Default --agent ${hcloud_server.agent.name} --replace --work _work --acceptTeeEula",
      "sudo ./svc.sh install && sudo ./svc.sh start",
    ]

    connection {
      type        = "ssh"
      user        = "root"
      private_key = tls_private_key.this.private_key_openssh
      host        = hcloud_server.agent.ipv4_address
    }
  }
}

resource "tls_private_key" "this" {
  algorithm   = "RSA"
}

resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.this.private_key_openssh
  filename        = "devops-agent-private-key.pem"
  file_permission = "0600"
}

resource "local_file" "public_key" {
  content         = tls_private_key.this.public_key_openssh
  filename        = "devops-agent-public-key.pem"
  file_permission = "0644"
}

output "ipv4" {
  value = hcloud_server.agent.ipv4_address
}