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
  local result="$?" 

  if [[ $result -ne "0" ]]; then
    echo false
    exit 1
  else
    echo true
    exit 0
  fi
}

get_ttl() {
  local out=$(ping -c 1 -W 2 "$1" 2>/dev/null)
  local result="$?"

  if [[ $result -ne "0" ]]; then
    exit 1
  else
    echo "$(echo "$out" | grep -oE "ttl=[0-9]*")"
    exit 0
  fi
}
