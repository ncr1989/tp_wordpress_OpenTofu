#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# Charger les identifiants OpenNebula
source /root/.tofu-opennebula

# Initialiser et créer l'infrastructure
tofu init -input=false
tofu apply -auto-approve

# Générer l'inventaire Ansible depuis OpenTofu
mkdir -p ansible
tofu output -raw inventaire > ansible/inventory.ini
printf '\n' >> ansible/inventory.ini

# Attendre que la VM soit accessible en SSH
ansible web -i ansible/inventory.ini -u root \
  -m ansible.builtin.wait_for_connection

# Installer et configurer WordPress
ansible-playbook -i ansible/inventory.ini -u root ansible/site.yml

# Tester le site WordPress
./ansible/test_wordpress.sh
