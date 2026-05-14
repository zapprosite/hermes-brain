#!/usr/bin/env bash
set -euo pipefail

paths=(
  "/srv/terraform-rapido"
  "/srv/ops/docs"
  "$HOME/.cloudflared"
  "/etc/cloudflared"
  "/srv/infra/cloudflare"
)

is_sensitive() {
  local path="$1"
  case "$path" in
    *.json|*.pem|*.env|*.tfstate|*.tfvars|*credentials*|*token*|*secret*)
      return 0
      ;;
  esac
  return 1
}

show_meta() {
  local path="$1"
  local type perms owner size sensitive
  type="$(stat -c '%F' "$path" 2>/dev/null || echo unknown)"
  perms="$(stat -c '%a' "$path" 2>/dev/null || echo unknown)"
  owner="$(stat -c '%U:%G' "$path" 2>/dev/null || echo unknown)"
  size="$(stat -c '%s' "$path" 2>/dev/null || echo unknown)"
  sensitive="no"
  if is_sensitive "$path"; then
    sensitive="yes"
  fi
  printf 'path=%s | type=%s | size=%s | mode=%s | owner=%s | sensitive=%s\n' "$path" "$type" "$size" "$perms" "$owner" "$sensitive"
}

for base in "${paths[@]}"; do
  if [[ ! -e "$base" ]]; then
    echo "missing: $base"
    continue
  fi
  show_meta "$base"
  if [[ -d "$base" ]]; then
    find "$base" -maxdepth 2 -mindepth 1 -print | sort | while IFS= read -r path; do
      show_meta "$path"
    done
  fi
done
