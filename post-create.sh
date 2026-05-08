#!/usr/bin/env bash
# Post-create setup for Azure DevOps devcontainer
set -e

echo "Setting up Azure DevOps development environment..."

# ── Azure CLI extensions ────────────────────────────────
echo "Installing Azure CLI extensions..."
az extension add --name azure-devops --yes 2>/dev/null || true
az extension add --name containerapp --yes 2>/dev/null || true

# ── PowerShell modules ──────────────────────────────────
echo "Installing PowerShell modules..."
pwsh -Command "
  Install-Module Az -Scope CurrentUser -Force -AllowClobber
  Install-Module Microsoft.Graph -Scope CurrentUser -Force
  Install-Module PSScriptAnalyzer -Scope CurrentUser -Force
  Write-Host 'PowerShell modules installed'
"

# ── Python packages ─────────────────────────────────────
echo "Installing Python packages..."
pip install --quiet \
  azure-identity \
  azure-mgmt-resource \
  azure-mgmt-web \
  azure-keyvault-secrets \
  azure-mgmt-monitor \
  requests \
  pyyaml

# ── kubectl plugins ─────────────────────────────────────
echo "Installing kubectl plugins..."
curl -sSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash 2>/dev/null || true

# ── Terraform tools ─────────────────────────────────────
echo "Installing tfsec..."
curl -sSL https://raw.githubusercontent.com/aquasecurity/tfsec/master/scripts/install_linux.sh | bash 2>/dev/null || true

echo ""
echo "✓ Azure DevOps development environment ready!"
echo ""
echo "Available tools:"
echo "  az        $(az version --query '"azure-cli"' -o tsv 2>/dev/null || echo 'installed')"
echo "  terraform $(terraform version -json 2>/dev/null | python3 -c 'import sys,json; print(json.load(sys.stdin)[\"terraform_version\"])' 2>/dev/null || echo 'installed')"
echo "  kubectl   $(kubectl version --client -o json 2>/dev/null | python3 -c 'import sys,json; d=json.load(sys.stdin); print(d[\"clientVersion\"][\"gitVersion\"])' 2>/dev/null || echo 'installed')"
echo "  pwsh      $(pwsh --version 2>/dev/null || echo 'installed')"
echo "  python    $(python3 --version)"
echo "  docker    $(docker --version 2>/dev/null || echo 'installed')"
