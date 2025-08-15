source "yandex" "ubuntu-troubleshooting" {
  image_name = "ubuntu-troubleshooting-{{ timestamp }}"

  folder_id           = var.folder_id
  source_image_family = "ubuntu-2204-lts"
  ssh_username        = "ubuntu"
  use_ipv4_nat        = "true"
  preemptible         = "true"

  zone      = var.zone
  subnet_id = var.subnet_id

  disk_size_gb = 20

  metadata_from_file = {
    user-data = "cloud-init.yaml"
  }

  skip_create_image = "false" # useful for debug
}

build {
  sources = ["source.yandex.ubuntu-troubleshooting"]

  provisioner "ansible" {
    playbook_file = "ansible/playbook.yml"
    user          = "ubuntu"
    use_proxy     = "false"
    galaxy_file   = "requirements.yml"
  }
}
