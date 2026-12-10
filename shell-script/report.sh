#!/usr/bin/env bash

scriptName="$0"
folder="$1"
loggingFile=$(dirname "${scriptName}")"/lib.sh"
declare -A objectCount

. "${loggingFile}"

if [[ -z "$folder" ]]; then log_err "Usage: ${scriptName} PATH...">&2; exit 1; fi
if [[ ! -e "$folder" ]]; then log_err "Usage: ${scriptName} PATH...">&2; exit 1; fi
if [[ ! -d "$folder" ]]; then log_err "Usage: ${scriptName} PATH...">&2; exit 1; fi

log_info "Report for ${folder}"

for object in "${folder}"/*; do
  if [[ -f "${object}" ]]; then 
    (( objectCount["Files"]++ ))
  elif [[ -d "${object}" ]]; then
    (( objectCount["Folders"]++ ))
  fi

  ext="${object##*.}"

  if [[ "${ext}" == "sh" ]]; then
    (( objectCount["Scripts"]++ ))
  fi

done

for count in "${!objectCount[@]}"; do
  log_info "${count}: ${objectCount[$count]}"
done
