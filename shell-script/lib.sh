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
