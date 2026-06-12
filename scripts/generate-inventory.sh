#!/bin/bash
# Generate Ansible inventory from Terraform output
# Usage: ./scripts/generate-inventory.sh [aws-terraform-dir]

TERRAFORM_DIR="${1:-../aws-terraform}"
INVENTORY_FILE="inventory/hosts"

cd "$(dirname "$0")/.."

if [ ! -d "$TERRAFORM_DIR" ]; then
  echo "Error: Terraform directory not found: $TERRAFORM_DIR" >&2
  exit 1
fi

cd "$TERRAFORM_DIR"
PUBLIC_IP=$(terraform output -raw public_ip 2>/dev/null)

if [ -z "$PUBLIC_IP" ]; then
  echo "Error: Could not get public_ip from Terraform output" >&2
  exit 1
fi

cd - > /dev/null

cat > "$INVENTORY_FILE" << EOF
[portfolio]
${PUBLIC_IP}

[portfolio:vars]
ansible_user=ec2-user
ansible_ssh_private_key_file=~/.ssh/portfolio-key
ansible_ssh_common_args=-o StrictHostKeyChecking=no
EOF

echo "Inventory generated: $INVENTORY_FILE -> $PUBLIC_IP"
