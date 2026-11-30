#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "⚠️  This will destroy all AWS resources created by this lab."
read -p "Are you sure you want to continue? (y/n): " confirm

if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
  echo "🔄 Destroying resources..."
  cd "$SCRIPT_DIR/terraform"
  terraform destroy
else
  echo "❌ Teardown canceled."
fi
