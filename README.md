# Unified Enterprise Observability — Azure Monitor, Managed Prometheus & Grafana

Single-pane-of-glass infrastructure observability platform deploying **Azure Monitor Workspace (Managed Prometheus)**, **Azure Managed Grafana**, **Scheduled KQL & PromQL Alert Rules**, **Maintenance Window Alert Processing Rules**, and executive **99.95% SLO/Uptime Dashboards** across hybrid Windows, Azure, and network estates.

## Architecture Overview

![Unified Enterprise Observability Architecture](docs/images/architecture.png)

## Deployment Workflow

![Unified Enterprise Observability Flow](docs/images/deployment-flow.png)

## Repository Contents

| Path | Description |
|---|---|
| `bicep/observability-platform.bicep` | Deploys Log Analytics Workspace, Azure Monitor Workspace (Managed Prometheus), Azure Managed Grafana, Action Group, and Maintenance Suppression Rule. |
| `alerts/promql-and-kql-alert-rules.yaml` | Production PromQL & KQL alert rule definitions (High CPU sustained, Disk < 10%, Heartbeat Missing, HTTP 5xx Error Budget Burn). |
| `dashboards/enterprise-noc-sla-dashboard.json` | Importable Grafana dashboard JSON tracking Hybrid Server Uptime, AKS Cluster Saturation, and 30-Day SLO Error Budget. |
| `scripts/Calculate-MonthlySloReport.ps1` | Queries Log Analytics Heartbeat/Availability telemetry and computes monthly 99.95% SLA attainment & downtime minutes per tier. |
| `runbooks/alert-fatigue-and-slo-governance-sop.md` | Alert severity taxonomy, patching suppression windows, and quarterly noisy-alert pruning checklist. |


## Practical Notes

- Never disable alert rules manually during monthly patching—use Azure Alert Processing Rules with recurring maintenance schedules so alerting resumes automatically without human error.

## Real-World Enterprise Context (Saudi Arabia & Egypt)

Unified enterprise observability platform using Azure Monitor Workspace (Managed Prometheus), Azure Managed Grafana, PromQL/KQL alert rules, Friday maintenance patch-suppression windows, and 99.95% SLO dashboards for KSA/Egypt leadership.

## Prerequisites & Target Environment

| Requirement | Specification |
|---|---|
| **Azure** | Azure Monitor Workspace + Azure Managed Grafana + Log Analytics Workspace |
| **Targets** | Azure VMs, AKS clusters, Arc-enabled on-prem servers, and network gateways |
| **Tooling** | Azure CLI, Bicep CLI, Grafana JSON dashboard importer |
| **Ports** | TCP 443 outbound for AMA/Prometheus remote-write ingestion & webhook alerts |

## Quick-Start Implementation Steps

1. **Clone & Review Parameters:**
   ```bash
   git clone https://github.com/Eng-WaleedHassan/enterprise-observability-azure-monitor-grafana.git
   cd enterprise-observability-azure-monitor-grafana
   ```
2. **Validate & Deploy Azure Infrastructure (Bicep):**
   ```bash
   az deployment group what-if --resource-group rg-prod-mena-01 --template-file bicep/observability-platform.bicep
   az deployment group create  --resource-group rg-prod-mena-01 --template-file bicep/observability-platform.bicep
   ```
3. **Run PowerShell Automation & Compliance Audits:**
   ```powershell
   .\scripts\Calculate-MonthlySloReport.ps1
   ```
4. **Import Policies, Queries & Dashboards:**
   Import `dashboards/enterprise-noc-sla-dashboard.json` into Microsoft Sentinel / Defender XDR / Entra ID / Intune / Grafana and validate in Report-Only / Audit mode before enforcement.

## Post-Deployment Verification Commands

```bash
Verify Managed Prometheus targets show UP and metrics populate Managed Grafana dashboards
Trigger test KQL/PromQL alert and confirm Action Group delivers Teams/Email alert
Confirm Alert Processing Rule suppresses non-critical noise during Friday 02:00–05:00 patching
```

## KSA & Egypt Multi-Site Topology & IP Plan

![enterprise-observability-azure-monitor-grafana Topology](docs/images/topology-and-matrix.png)

## Enterprise IP Addressing & VLAN Allocation Plan (KSA & Egypt)

| Site / Segment | Subnet / CIDR | VLAN | Purpose & Security Zone |
|---|---|---|---|
| **Riyadh HQ — Core Servers & AD** | `10.10.10.0/24` | VLAN 10 | Domain Controllers, AD CS PKI, DNS/DHCP, Management |
| **Riyadh HQ — ERP & App Tier** | `10.10.20.0/24` | VLAN 20 | SQL Always On, VMware vCenter, ERP/SharePoint/RDS |
| **Riyadh HQ — Backup & Storage** | `10.10.30.0/24` | VLAN 30 | Veeam v12 Hardened Linux Immutable Repo, iSCSI/vSAN |
| **Cairo Operations / DR Site** | `10.20.10.0/24` | VLAN 10 | Cairo Local DC, Branch File Sync, Secondary Firewall |
| **Regional Branches (Jeddah/Dammam/Alex)** | `10.30.0.0/16` | VLAN 40 | Branch Users, POS/Kiosk, Branch Switching & Wi-Fi |
| **Azure UAE North Hub & Spokes** | `10.100.0.0/16` | Cloud VNet | GatewaySubnet, Azure Firewall, Private Endpoints, AVD |
| **Isolated OT / Medical IoT / Quarantine** | `10.90.0.0/24` | VLAN 90/999 | Zero-Trust Isolated Zone (No Direct Internet Egress) |


## Notion Workspace Integration

Import the bundled `notion/` folder (`notion/Notion-Project-Hub.md` + `notion/implementation-tasks.csv`) directly into **Notion** (*Settings → Import → Markdown & CSV*) for an interactive project hub and task board.

## Author, Services & Direct Contact

**Waleed Abdel Wanis Hassan Hassanin** — *Senior IT Infrastructure & Systems Engineer | Founder of ServaSpace*  
12+ years of hands-on enterprise experience across **Saudi Arabia (Riyadh — Council of Cooperative Societies, 2015–2024; Al Sabiqat Technical Consultant, 2024–Present)** and **Egypt (Cairo — Independent Senior Consultant & Founder of ServaSpace)**.

- **Personal CV & Portfolio Website:** [https://waleedhassan.servaspace.com](https://waleedhassan.servaspace.com) *(Official ATS Executive CV & PDF)*
- **Enterprise IT & Cloud Services:** [https://servaspace.com](https://servaspace.com)
- **WhatsApp (Primary):** [+20 103 7777 823](https://wa.me/201037777823)
- **WhatsApp (Secondary):** [+20 155 44 82 882](https://wa.me/201554482882)
- **LinkedIn:** [https://www.linkedin.com/in/Eng-WaleedHassan](https://www.linkedin.com/in/Eng-WaleedHassan)
- **GitHub:** [https://github.com/Eng-WaleedHassan](https://github.com/Eng-WaleedHassan)
- **Email:** [eng.waleedhassan12@gmail.com](mailto:eng.waleedhassan12@gmail.com)
- **Certifications:** Fortinet NSE 4 FortiOS (2026) | Microsoft SC-300, AZ-104, MD-102 (2026) | Cisco CCNP Enterprise | MCSE (Cloud, Productivity, SharePoint, Server) | MCSA | Veeam & VMware Enterprise Specialist
