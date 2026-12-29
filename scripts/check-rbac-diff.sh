#!/usr/bin/env bash
set -euo pipefail
#set -x

BASE_SHA=""
HEAD_SHA="HEAD"
FIXTURES="tests/test-*/values.yaml"
CHART_DIR="charts/helm-chart-of-the-death"
SCRIPT_DIR="$(dirname $0)"

function usage {
	echo "usage: $0 --base base_sha --head head_sha --fixtures tests/test-*/values.yaml" 1>&2
	exit 1
}

while (($#)); do
  case "$1" in
    --base)     BASE_SHA="$2"; shift 2 ;;
    --head)     HEAD_SHA="$2"; shift 2 ;;
    --fixtures) FIXTURES="$2"; shift 2 ;;
    *) echo "Unknown argument: $1" >&2; usage ;;
  esac
done

if [ -z "$BASE_SHA" ]; then
	echo "missing --base <commit>" 1>&2
	exit 1
fi
#if [ -z "$HEAD_SHA" ]; then
#	echo "missing --head <commit>" 1>&2
#	exit 1
#fi

tmp=$(mktemp -d)
base_dir="$tmp/base"
head_dir="$tmp/head"
trap 'git worktree remove --force "$base_dir" >/dev/null 2>&1 || true
      git worktree remove --force "$head_dir" >/dev/null 2>&1 || true
      rm -rf "$tmp"' EXIT

git worktree add --detach "$base_dir" "$BASE_SHA"
git worktree add --detach "$head_dir" "$HEAD_SHA"

mkdir -p "rbac-diff"

# Expand fixture paths from HEAD, then require a matching fixture in BASE.
shopt -s nullglob
head_fixtures=( "$head_dir"/$FIXTURES )
((${#head_fixtures[@]})) || {
  echo "No fixtures matched: $FIXTURES" >&2
  exit 1
}

filter_kinds() {
  # filter multidocs by kind and remove labels and annotations for better diff
  local expr='true'
  for kind in Alertmanager Alloy APIService BackupStorageLocation Certificate CiliumNodeConfig ClusterIssuer ConfigMap CronJob CustomResourceDefinition DaemonSet Deployment GitRepository HelmRepository HorizontalPodAutoscaler HTTPRoute Ingress IngressClass Issuer Job Kustomization MutatingWebhookConfiguration Namespace NetworkPolicy PersistentVolumeClaim Pod PodDisruptionBudget PodMonitor PolicyException PriorityClass Prometheus PrometheusRule Schedule Secret Service ServiceAccount ServiceMonitor StatefulSet OCIRepository ValidatingPolicy ValidatingWebhookConfiguration VolumeSnapshotLocation; do
    expr+=" and .kind != \"$kind\""
  done
  yq -r 'select('"$expr"') | del(.metadata.annotations) | del(.metadata.labels)'
}

for head_values in "${head_fixtures[@]}"; do
  rel_values=${head_values#"$head_dir"/}
  base_values="$base_dir/$rel_values"
  fixture=$(basename "$(dirname "$rel_values")")

  if [[ ! -f "$base_values" ]]; then
    echo "Fixture is new in HEAD: $rel_values" | tee "rbac-diff/$fixture.diff"
    continue
  fi

  # first render
  helm template test "$base_dir/$CHART_DIR" -f "$head_values" > "$tmp/$fixture.base.render1"
  helm template test "$head_dir/$CHART_DIR" -f "$head_values" > "$tmp/$fixture.head.render1"

  # second render: render HelmRelease of output of fist render
  $SCRIPT_DIR/render_helmreleases.sh "$tmp/$fixture.base.render1" > "$tmp/$fixture.base.render2"
  $SCRIPT_DIR/render_helmreleases.sh "$tmp/$fixture.head.render1" > "$tmp/$fixture.head.render2"

  # extract RBAC manifests
  cat "$tmp/$fixture.base.render2" | filter_kinds > "$tmp/$fixture.base.rbac"
  cat "$tmp/$fixture.head.render2" | filter_kinds > "$tmp/$fixture.head.rbac"

  if ! diff -u "$tmp/$fixture.base.rbac" "$tmp/$fixture.head.rbac" \
      > "rbac-diff/$fixture.diff"; then
    echo "RBAC changed for $fixture"
  else
    rm "rbac-diff/$fixture.diff"
  fi
done
