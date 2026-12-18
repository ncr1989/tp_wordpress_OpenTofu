#!/usr/bin/env bash
set -eu

tofu apply -auto-approve
mkdir -p ansible
tofu output -raw inventaire > ansible/inventory.ini

ansible web -i ansible/inventory.ini -m ansible.builtin.wait_for_connection
ansible-playbook -i ansible/inventory.ini ansible/site.yml
