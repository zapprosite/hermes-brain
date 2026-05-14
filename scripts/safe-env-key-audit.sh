#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "usage: $0 [--write-example OUTPUT] ENV_FILE"
}

write_example=""
env_file=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --write-example)
      shift
      [[ $# -gt 0 ]] || { usage; exit 2; }
      write_example="$1"
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      if [[ -n "$env_file" ]]; then
        usage
        exit 2
      fi
      env_file="$1"
      ;;
  esac
  shift
done

[[ -n "$env_file" ]] || { usage; exit 2; }

if [[ ! -e "$env_file" ]]; then
  echo "missing: $env_file"
  exit 0
fi

perms="$(stat -c '%a' "$env_file" 2>/dev/null || echo 'unknown')"
owner="$(stat -c '%U:%G' "$env_file" 2>/dev/null || echo 'unknown')"
echo "file: $env_file"
echo "mode: $perms"
echo "owner: $owner"

keys=()
line_no=0

while IFS= read -r line || [[ -n "$line" ]]; do
  line_no=$((line_no + 1))
  trimmed="${line#"${line%%[![:space:]]*}"}"
  [[ -z "$trimmed" ]] && continue
  [[ "${trimmed:0:1}" == "#" ]] && continue
  if [[ "$trimmed" != *"="* ]]; then
    echo "suspicious-line:$line_no"
    continue
  fi
  key="${trimmed%%=*}"
  key="${key#export }"
  key="${key%"${key##*[![:space:]]}"}"
  if [[ "$key" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
    echo "$key=<redacted>"
    keys+=("$key")
  else
    echo "suspicious-line:$line_no"
  fi
done < "$env_file"

if [[ -n "$write_example" ]]; then
  : > "$write_example"
  for key in "${keys[@]}"; do
    printf '%s=change-me\n' "$key" >> "$write_example"
  done
  echo "example-written: $write_example"
fi
