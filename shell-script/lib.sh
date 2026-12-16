#!/usr/bin/env bash

log_info() {
  echo "[INFO] ${1}"
}

log_err() {
  echo "[ERR] ${1}">&2
}

log_warn() {
  echo "[WARN] ${1}">&2
}

is_up() {
  ping -c 1 -W 2 "$1" 2>/dev/null >/dev/null
}

get_ttl() {
  local out
  local result

  out=$(ping -c 1 -W 2 "$1" 2>/dev/null)
  result="$?"

  if [[ $result -ne "0" ]]; then
    exit 1
  else
    echo "$(echo "$out" | grep -oE "ttl=[0-9]*")"
    exit 0
  fi
}
