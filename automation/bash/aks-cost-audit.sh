#!/usr/bin/env bash
set -euo pipefail

echo "=== AKS Node & Pod Resource Utilization Audit ==="
kubectl top nodes || { echo "Metrics server unavailable"; exit 1; }

echo ""
echo "=== Pods Without CPU/Memory Limits (FinOps Risk) ==="
kubectl get pods --all-namespaces -o json | jq -r '
  .items[] |
  select(.metadata.namespace != "kube-system") |
  .metadata.namespace as $ns |
  .metadata.name as $pod |
  .spec.containers[] |
  select(.resources.limits == null or .resources.requests == null) |
  "\($ns)/\($pod) -> container \(.name) missing requests/limits"
'
