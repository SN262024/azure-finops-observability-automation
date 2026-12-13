# Azure FinOps, Automation & Observability Suite

![PowerShell](https://img.shields.io/badge/Automation-PowerShell_%26_Bash-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Azure Monitor](https://img.shields.io/badge/Observability-Log_Analytics_%26_App_Insights-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Prometheus & Grafana](https://img.shields.io/badge/Metrics-Prometheus_%26_Grafana-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![FinOps](https://img.shields.io/badge/FinOps-Right--Sizing_%26_Hot%2FCool-10B981?style=for-the-badge)

Production-ready **PowerShell and Bash FinOps automation runbooks**, **Azure Policy cost/security guardrails**, **Storage Hot/Cool lifecycle tiering**, **VM auto-shutdown scheduling**, and **Log Analytics + Application Insights + Prometheus + Grafana** observability configurations.

---

## FinOps & Observability Architecture

```mermaid
flowchart LR
    Workloads["VMs, VMSS, AKS & Storage Accounts"] --> Telemetry["Log Analytics + App Insights + Prometheus"]
    Telemetry --> Alerts["Azure Monitor Action Groups & Alert Rules"]
    Telemetry --> Security["Microsoft Sentinel & Defender for Cloud"]
    Telemetry --> Grafana["Grafana Dashboards"]
    Workloads --> FinOps["PowerShell & Bash FinOps Runbooks"]
    FinOps --> Actions["Right-Sizing + Auto-Shutdown + Hot/Cool Tiering"]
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
│   │   ├── Get-IdleAzureResources.ps1        # Detects unattached disks & orphaned Public IPs
│   │   ├── Invoke-VmRightSizingReport.ps1    # Audits VM CPU via Azure Monitor Metrics
│   │   └── Set-VmAutoShutdownSchedule.ps1    # Enforces non-prod VM shutdown schedules
│   └── bash/
│       ├── aks-cost-audit.sh                 # Checks AKS node usage & missing pod limits
│       └── vm-disk-cleanup.sh                # Identifies aged VM snapshots for cleanup
├── policies/
│   ├── require-cost-tags.json                # Enforces Environment & Owner tags
│   ├── allowed-vm-skus.json                  # Restricts VMs to approved cost-effective SKUs
│   ├── deny-public-ip-spoke.json             # Blocks unapproved Spoke Public IPs
│   └── storage-lifecycle-hot-cool.json       # Automated Hot -> Cool -> Archive blob tiering
└── observability/
    ├── prometheus-aks-scrape.yaml            # Prometheus pod-annotation scrape config
    ├── aks-alerts-rules.yaml                 # Pod CPU & CrashLoopBackOff alerting rules
    ├── azure-monitor-action-group.json       # ARM template for Azure Monitor Action Groups
    └── defender-sentinel-diagnostics.json    # Log Analytics & Application Insights workspace
```

---

## Quick Start

```powershell
# Export unattached managed disks and orphaned public IPs
pwsh ./automation/powershell/Get-IdleAzureResources.ps1 -OutputCsvPath ./idle-resources.csv

# Apply daily 20:00 IST auto-shutdown to non-prod VMs
pwsh ./automation/powershell/Set-VmAutoShutdownSchedule.ps1 -ResourceGroup "rg-spoke-dev" -ShutdownTime "2000"

# Identify underutilized VMs (<15% average CPU)
pwsh ./automation/powershell/Invoke-VmRightSizingReport.ps1 -ResourceGroup "rg-spoke-prod" -CpuThresholdPercent 15
```
