#!/usr/bin/env bash

numArgs="$#"
scriptName="$0"

if [[ "$#" -eq "0" ]]; then echo "Usage: ${scriptName##*/} PATH..." >&2; exit 1; fi


while [[ "$#" -gt "0" ]]; do
  if [[ ! -e "$1" ]]; then echo "${1} missing"; shift; continue; fi
  if [[ -d "$1" ]]; then echo "${1} directory"; shift; continue; fi
  
  fileStat=$(stat -c '%a %U' "${1}")
  permission=$(echo "$fileStat" | cut -d " " -f 1)
  owner=$(echo "$fileStat" | cut -d " " -f 2)

  echo "$1 file perms $permission owner $owner"
  if [[ "$permission" == "777" || "$permission" == "666" ]]; then echo "  WARNING: anyone can write ${1}"; fi
  shift
done
