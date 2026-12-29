#!/usr/bin/env bash
# Runs yoke's catalog tests against the files in this folder.
# usage: ./check.sh [YOKE_CHECKOUT]   (default: yoke main, or $YOKE_REF)
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
if [ $# -gt 0 ]; then
  yoke=$(cd "$1" && pwd)
else
  yoke=$work/yoke
  git init -q "$yoke"
  git -C "$yoke" fetch -q --depth 1 https://github.com/qiangli/yoke.git "${YOKE_REF:-main}"
  git -C "$yoke" checkout -q FETCH_HEAD
fi
grep -q "github.com/dhnt/fleet " "$yoke/go.mod" || {
  echo "check: this yoke does not read dhnt/fleet yet; pass a checkout that does: ./check.sh DIR" >&2
  exit 1
}
cp "$yoke/go.mod" "$work/check.mod"
cp "$yoke/go.sum" "$work/check.sum"
export GOWORK=off
bashy go mod edit -replace "github.com/dhnt/fleet=$here" "$work/check.mod"
cd "$yoke"
bashy go test -mod=mod -modfile="$work/check.mod" ./pkg/fleet/... -count=1
# These two read tool files as well.
bashy go test -mod=mod -modfile="$work/check.mod" ./pkg/broker -run '^TestZeroPassthroughAudit$' -count=1
bashy go test -mod=mod -modfile="$work/check.mod" ./pkg/meet -run '^TestMeetingAgentsLaunchWithoutWeakeningTheHost$' -count=1
