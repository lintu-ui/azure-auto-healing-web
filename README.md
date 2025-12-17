# Self-Healing Azure Web Architecture

This project deploys a highly available, self-healing NGINX web server environment using Terraform on Azure.

## Architecture Overview
* **Self-Healing**: Powered by Azure VMSS `automatic_instance_repair`. If the Load Balancer health probe fails for a VM, Azure automatically terminates and replaces it.
* **N+1 Capacity**: Deploys a minimum of 2 instances (Standard_B1s/B2s) across a Load Balancer to ensure no single point of failure.
* **Provisioning**: Uses `cloud-init` (user-data) to automatically install Docker and pull the latest NGINX image upon instance creation.

## Deliverables
- **IaC**: Terraform modules for Networking, Load Balancing, and Compute.
- **Cost**: Estimated under $20 AUD/month (Free Tier eligible).
- **Automation**: One-command deployment via `terraform apply`.

## Steps to Run
1. Ensure you have Azure CLI installed and are logged in: `az login`.
2. Initialize the project:
   ```bash
   terraform init
   Architecture Diagram Description
Since you need to provide a diagram, here is the logic you should draw (or use a tool like Draw.io):



1.  **Public IP**: Receives traffic from the internet.
2.  **Azure Load Balancer**: Directs traffic to the Backend Pool on Port 80.
3.  **Health Probe**: Checks `/` on Port 80 every 5 seconds.
4.  **VM Scale Set**: Contains 2+ Linux VMs.
5.  **The "Healing" Loop**: The Scale Set monitors the Health Probe. If Probe = `Unhealthy`, the Scale Set triggers a `Delete` and `Create` action on the specific VM instance.

---

### 3. Estimated Monthly Cost (AUD)
Based on current Azure pricing for a **Pay-As-You-Go** (or Free Tier) account:

| Component | Quantity | Monthly Cost (AUD) |
| :--- | :--- | :--- |
| **Standard_B1s VM** | 2 | Free (750 hrs/mo) |
| **Standard HDD (32GB)** | 2 | ~$3.50 |
| **Standard Load Balancer** | 1 | ~$11.00 |
| **Data Transfer** | 5GB | Free |
| **Total** | | **~$14.50 AUD** |

> **Note:** This fits comfortably within your **≤ $20 AUD** requirement.