#!/usr/bin/env bash
set -euo pipefail

DAYS_OLD="${1:-30}"
CUTOFF_DATE=$(date -u -d "$DAYS_OLD days ago" +"%Y-%m-%dT%H:%M:%SZ" 2>/dev/null || date -u +"%Y-%m-%dT%H:%M:%SZ")

echo "Listing Azure snapshots older than $DAYS_OLD days (before $CUTOFF_DATE)..."
az snapshot list --query "[?timeCreated<'$CUTOFF_DATE'].{Name:name, ResourceGroup:resourceGroup, SizeGB:diskSizeGb, Created:timeCreated}" -o table
