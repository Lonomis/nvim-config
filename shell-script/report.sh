#!/usr/bin/env bash

script_dir=$(dirname "$0")
argument="$1"

files=0
folders=0
scripts=0

. "$script_dir/lib.sh" || exit 1

if [[ -z $argument ]]; then log_err "Usage: ${0##*/} DIR"; exit 1; fi
if [[ ! -d $argument ]]; then log_err "Not a directory: $argument"; exit 1; fi

log_info "Report for $argument"

for object in "${1}"/*; do
  if [[ ! -e $object ]]; then continue; fi
  
  if [[ -d $object ]]; then (( folders++ )); continue; fi
  if [[ -f $object ]]; then
    objectName="${object##*/}"
    fileExt="${objectName##*.}"

    (( files++ ));
    if [[ $fileExt == "sh" ]]; then (( scripts++ )); fi 
  fi
done

log_info "Files: $files"
log_info "Folders: $folders"
log_info "Scripts: $scripts"

exit 0
