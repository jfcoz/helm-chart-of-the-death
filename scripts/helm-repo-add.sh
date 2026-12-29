#!/bin/bash
set -euo pipefail
yq -r '.repositories[] | select((.url | test("^oci://")) | not) | [.name, .url] | @tsv' charts/helm-chart-of-the-death/values.yaml |
while IFS=$'\t' read -r name url; do
  helm repo add "$name" "$url"
done

helm repo update
