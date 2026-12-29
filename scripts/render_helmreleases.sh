#!/bin/bash

set -euo pipefail

DEBUG=0
dryrun="--dry-run=client"
apiversions='--api-versions objectbucket.io/v1alpha1,monitoring.coreos.com/v1 --kube-version=1.32.0'

function usage {
	echo "usage: $0 manifests.yaml" 1>&2
	exit 1
}

function debug {
	local message="$1"
	if [ $DEBUG -eq 1 ]; then
		echo "DEBUG $message" 1>&2
	fi
}

if [ -z "$1" ]; then
	usage
fi
MANIFESTS="$1"

if [ ! -f "$MANIFESTS" ]; then
	echo "missing $MANIFESTS"
fi


handle_helmrelease() {
  local yaml=$1
  debug "HelmRelease found"
  values=$(yq -r '.spec.values // ""' <<<"$yaml")
  name=$(yq -r '.metadata.name // ""' <<<"$yaml")
  namespace=$(yq -r '.metadata.namespace // ""' <<<"$yaml")
  repokind=$(yq -r '.spec.chart.spec.sourceRef.kind // ""' <<<"$yaml")
  chartref_kind=$(yq -r '.spec.chartRef.kind // ""' <<<"$yaml")
  debug "namespace=$namespace, name=$name, repokind=$repokind, chartref_kind=$chartref_kind"
  if [ "$repokind" == "HelmRepository" ]; then
    chart=$(yq -r '.spec.chart.spec.chart' <<<"$yaml")
    version=$(yq -r '.spec.chart.spec.version' <<<"$yaml")
    repo=$(yq -r '.spec.chart.spec.sourceRef.name' <<<"$yaml")
    repo_options="$repo/$chart --version=$version"
  elif [ "$chartref_kind" == "OCIRepository" ]; then
    chartref_name=$(yq -r '.spec.chartRef.name' <<<"$yaml")
    chartref_namespace=$(yq -r '.spec.chartRef.namespace' <<<"$yaml")
    repo_yaml=$(yq -r 'select(.metadata.namespace=="'"$chartref_namespace"'" and .metadata.name=="'"$chartref_name"'" and .kind=="'"$chartref_kind"'")' $MANIFESTS)
    repo_url=$(yq -r '.spec.url' <<<"$repo_yaml")
    repo_tag=$(yq -r '.spec.ref.tag' <<<"$repo_yaml")
    debug "repo_url=$repo_url repo_tag=$repo_tag"
    repo_options="$repo_url --version $repo_tag"
  else
    echo "Unsupported $repokind"
    echo "$yaml"
    exit 1
  fi

  helm -n $namespace template $name $repo_options $dryrun $apiversions -f <(printf '%s\n' "$values")
}

handle_passthrough() {
  local yaml=$1
  printf '%s\n---\n' "$yaml"
}

handle_document() {
  local yaml=$1
  local kind

  kind=$(yq -r '.kind // ""' <<<"$yaml")

  case "$kind" in
    HelmRelease)
      handle_helmrelease "$yaml"
      ;;
    *)
      handle_passthrough "$yaml"
      ;;
  esac
}



while IFS= read -r encoded; do
  yaml=$(printf '%s' "$encoded" | base64 -d)
  handle_document "$yaml"
done < <(yq -r -N '. | to_yaml | @base64' "$MANIFESTS")
