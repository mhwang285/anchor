#!/bin/sh

COMMIT_MSG_FILE="$1"
COMMIT_SOURCE="${PRE_COMMIT_COMMIT_MSG_SOURCE:-$2}"

# Skip merges, squashes, and amends/reuse (-c/-C/--amend)
case "$COMMIT_SOURCE" in
  merge|squash|commit) exit 0 ;;
esac

dirs=$(git diff --cached --name-only \
  | grep '/' \
  | cut -d/ -f1 \
  | sort -u \
  | paste -sd, -)

[ -z "$dirs" ] && exit 0

prefix="[$dirs]"

if head -n1 "$COMMIT_MSG_FILE" | grep -qF "$prefix"; then
  exit 0
fi

tmp=$(mktemp)
{ printf '%s ' "$prefix"; cat "$COMMIT_MSG_FILE"; } > "$tmp" && mv "$tmp" "$COMMIT_MSG_FILE"
