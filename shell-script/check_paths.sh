#!/usr/bin/env bash

numArgs="$#"
scriptName="${0##*/}"
missingNo=0

if [[ "$numArgs" -eq "0" ]]; then echo "Usage: ${scriptName} PATH...">&2; exit 1; fi

while [[ "$#" -ne "0" ]]; do
  size=0
  if [[ -e $1 ]]; then
    if [[ -d $1 ]]; then
      echo "$1  directory"
    elif [[ -f $1 ]]; then
      size=$(stat -c "%s" "$1")
      
      if [[ $size -eq "0" ]]; then
        echo "${1}  empty file"
      else
	echo "${1}  file, ${size} bytes"
      fi
    else
      echo "${1}  other"
    fi
  else
    echo "${1}  missing"
    (( missingNo++ ))
  fi
  shift;
done

if [[ $missingNo -ne "0" ]]; then
  echo "${missingNo} missing">&2
  exit 3
else
  exit 0
fi
