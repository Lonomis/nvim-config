#!/usr/bin/env bash

folder=$(dirname "$0")
argument="$1"

files=0
folders=0
scripts=0

. "$folder"/lib.sh

if [[ -z $1 ]]; then log_err "Usage: ${0##*/} ${1}">&2; exit 1; fi
if [[ ! -d $1 ]]; then log_err "Not a directory: ${1}">&2; exit 1; fi

log_info "Report for ${1}"

for object in "${1}"/*; do
  if [[ ! -e $object ]]; then continue; fi
  
  if [[ -d $object ]]; then (( folders++ )); continue; fi
  if [[ -f $object ]]; then
    objectName="${object##*/}"
    fileExt="${objectName##*.}"

    (( files++ ));
    if [[ $fileExt == "sh" ]]; then (( scripts++ )); continue; fi 
  fi
done

log_info "Files: $files"
log_info "Folders: $folders"
log_info "Scripts: $scripts"

exit 0
