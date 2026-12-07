#!/usr/bin/env bash

numArgs="$#"
scriptName="$0"

if [[ "$numArgs" -eq "0" ]]; then echo "Usage: ${0##*/} FILE..." >&2; exit 1; fi 

while [[ "$#" -gt "0" ]]; do
  fullName="${1##*/}"
  if [[ "$fullName" != *.* ]]; then echo "${fullName} -> no extension"; shift; continue; fi
  if [[ "$fullName" == .* ]]; then echo "${fullName} -> hidden file, skipped"; shift; continue; fi

  stem="${fullName%%.*}"
  base="${fullName%.*}"
  ext="${fullName##*.}"
  fullExt="${fullName#*.}"

  echo "${fullName} -> stem: ${stem} base: ${base} ext: ${ext} full ext: ${fullExt}"
  
  shift;
done
