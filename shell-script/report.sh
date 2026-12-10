#!/usr/bin/env bash

scriptName="$0"
folder="$1"
loggingFile=$(dirname "${scriptName}")"/lib.sh"

declare -A objectCount
objectCount["Files"]=0
objectCount["Folders"]=0
objectCount["Scripts"]=0

. "${loggingFile}"

if [[ -z "$folder" ]]; then log_err "Usage: ${scriptName} DIR..."; exit 1; fi
if [[ ! -d "$folder" ]]; then log_err "Not a directory: ${folder}"; exit 1; fi

log_info "Report for ${folder}"

for object in "${folder}"/*; do
  if [[ -f "${object}" ]]; then 
    (( objectCount["Files"]++ ))
   fileName="${object##*/}" 
   ext="${fileName##*.}"

   if [[ "${ext}" == "sh" ]]; then
      (( objectCount["Scripts"]++ ))
   fi
  elif [[ -d "${object}" ]]; then
    (( objectCount["Folders"]++ ))
  fi

done

log_info "Files: ${objectCount["Files"]}"
log_info "Folders: ${objectCount["Folders"]}"
log_info "Scripts: ${objectCount["Scripts"]}"

exit 0;
