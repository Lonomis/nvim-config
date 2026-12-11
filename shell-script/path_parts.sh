#!/usr/bin/env bash

numArgs="$#"
scriptName="$0"

if [[ "$numArgs" -eq "0" ]]; then echo "Usage: ${scriptName##*/} PATH...">&2; exit 1; fi

while [[ "${#}" -ne "0" ]]; do
  
  file="${1##*/}"

  if [[ ${1} = */* ]]; then 
    if [[ ${1} = /* ]]; then
      folder="/"
    else
      folder="${1%/*}"  
    fi
  else
    folder="."
  fi

  if [[ ${file} = *.* ]]; then
    ext="${file##*.}" 
  else
    ext="none"
  fi
  
  echo "${1} -> folder: ${folder}  name: ${file}  ext: ${ext}"
  shift
done
