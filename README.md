# devcontainer-azure-devops

VS Code Dev Container for Azure and DevOps engineering. One-click development environment with all tools pre-installed — Azure CLI, Terraform, kubectl, Helm, PowerShell, Python, Docker-in-Docker, and GitHub CLI.

## Included Tools

| Tool | Purpose |
|---|---|
| Azure CLI + Bicep | Azure resource management |
| Terraform + tflint + tfsec | IaC development and security scanning |
| kubectl + Helm | Kubernetes management |
| PowerShell + Az + Microsoft.Graph | Azure and Entra automation |
| Python 3.11 + Azure SDK | Azure automation scripting |
| Docker-in-Docker | Container builds inside the devcontainer |
| GitHub CLI | Repository and PR management |

## VS Code Extensions

Pre-installed:
- HashiCorp Terraform
- Azure Bicep
- Azure Functions
- Docker
- Kubernetes
- PowerShell
- Python
- YAML
- GitLens

## Quick Start

### Prerequisites
- VS Code
- [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- Docker Desktop

### Open in Dev Container

```bash
git clone https://github.com/alilihic/devcontainer-azure-devops
code devcontainer-azure-devops
# VS Code prompts: "Reopen in Container" → click it
```

Or press `F1` → `Dev Containers: Reopen in Container`

## Azure Authentication

Your local `~/.azure` credentials are mounted into the container:

```bash
# Already authenticated if you ran 'az login' locally
az account show

# Or authenticate inside the container
az login
```

## Forwarded Ports

| Port | Service |
|---|---|
| 3000 | Grafana |
| 8080 | Application |
| 9090 | Prometheus |
| 5601 | Kibana |

## Author

Ali Lihic — [linkedin.com/in/ali-lihic](https://linkedin.com/in/ali-lihic)
