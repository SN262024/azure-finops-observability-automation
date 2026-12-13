# Azure FinOps, Automation & Observability Suite

![PowerShell](https://img.shields.io/badge/Automation-PowerShell_%26_Bash-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Azure Monitor](https://img.shields.io/badge/Observability-Azure_Monitor_%26_Log_Analytics-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Prometheus & Grafana](https://img.shields.io/badge/Metrics-Prometheus_%26_Grafana-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

Production-ready **PowerShell and Bash automation runbooks**, **Azure Policy cost/security guardrails**, and **Prometheus / Grafana / Azure Monitor observability** configurations for continuous AKS cluster efficiency, VM right-sizing, and cloud cost governance.

---

## FinOps & Observability Loop

```mermaid
flowchart LR
    Workloads["AKS Clusters & Azure VMs"] --> Telemetry["Azure Monitor + Prometheus Scrape"]
    Telemetry --> Alerts["Action Groups & Alert Rules"]
    Telemetry --> Grafana["Grafana Dashboards"]
    Telemetry --> Audit["PowerShell & Bash FinOps Runbooks"]
    Audit --> RightSize["VM Right-Sizing & Disk Cleanup"]
    Policies["Azure Policies (Tags, SKUs, No Public IP)"] --> Workloads
```

---

## Repository Structure

```text
azure-finops-observability-automation/
├── .gitignore
├── LICENSE
├── README.md
├── automation/
│   ├── powershell/
│   │   ├── Get-IdleAzureResources.ps1      # Detects unattached disks & orphaned Public IPs
│   │   └── Invoke-VmRightSizingReport.ps1  # Audits VM CPU via Azure Monitor Metrics
│   └── bash/
│       ├── aks-cost-audit.sh               # Checks AKS node usage & missing pod limits
│       └── vm-disk-cleanup.sh              # Identifies aged VM snapshots for cleanup
├── policies/
│   ├── require-cost-tags.json              # Enforces Environment & Owner tags
│   ├── allowed-vm-skus.json                # Restricts VMs to approved cost-effective SKUs
│   └── deny-public-ip-spoke.json           # Blocks unapproved Spoke Public IPs
└── observability/
    ├── prometheus-aks-scrape.yaml          # Prometheus pod-annotation scrape config
    ├── aks-alerts-rules.yaml               # Pod CPU & CrashLoopBackOff alerting rules
    └── azure-monitor-action-group.json     # ARM template for Azure Monitor Action Groups
```

---

## Quick Start

```powershell
# Export unattached managed disks and orphaned public IPs
pwsh ./automation/powershell/Get-IdleAzureResources.ps1 -OutputCsvPath ./idle-resources.csv

# Identify underutilized VMs in a resource group (<15% average CPU)
pwsh ./automation/powershell/Invoke-VmRightSizingReport.ps1 -ResourceGroup "rg-spoke-prod" -CpuThresholdPercent 15
```

```bash
# Audit AKS pods missing CPU/memory resource limits
chmod +x ./automation/bash/aks-cost-audit.sh
./automation/bash/aks-cost-audit.sh
```
