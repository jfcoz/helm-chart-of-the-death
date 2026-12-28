#!/usr/bin/env bash
set -euo pipefail
set -x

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

for head_values in "${head_fixtures[@]}"; do
  rel_values=${head_values#"$head_dir"/}
  base_values="$base_dir/$rel_values"
  fixture=$(basename "$(dirname "$rel_values")")

  if [[ ! -f "$base_values" ]]; then
    echo "Fixture is new in HEAD: $rel_values" | tee "rbac-diff/$fixture.diff"
    continue
  fi

  base_render="$tmp/$fixture.base.yaml"
  head_render="$tmp/$fixture.head.yaml"
  base_full_render="$tmp/$fixture.full.base.yaml"
  head_full_render="$tmp/$fixture.full.head.yaml"

  helm template test "$base_dir/$CHART_DIR" \
    -f "$head_values" > "$base_render"
  helm template test "$head_dir/$CHART_DIR" \
    -f "$head_values" > "$head_render"

  $SCRIPT_DIR/render_helmreleases.sh "$base_render" > "$base_full_render"
  $SCRIPT_DIR/render_helmreleases.sh "$head_render" > "$head_full_render"

  # TODO: filter results for RBAC only
  # temp for test
  cp "$base_render" "$tmp/$fixture.base.rbac"
  cp "$head_render" "$tmp/$fixture.head.rbac"

  if ! diff -u "$tmp/$fixture.base.rbac" "$tmp/$fixture.head.rbac" \
      > "rbac-diff/$fixture.diff"; then
    echo "RBAC changed for $fixture"
  else
    rm "rbac-diff/$fixture.diff"
  fi
done
