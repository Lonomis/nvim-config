#!/usr/bin/env bash

numArgs="$#"
scriptName="${0##*/}"
bigCount=0
total=0

if [[ $numArgs -ne "2" ]]; then echo "Usage: ${scriptName} DIR LIMIT">&2; exit 1; fi
if [[ ! -d $1 ]]; then echo "Not a directory: ${1}">&2; exit 1; fi
if [[ ! $2 =~ ^[0-9]+$ ]]; then echo "LIMIT must be a whole number: ${2}">&2; exit 1; fi

for object in "${1}"/*; do
  if [[ ! -f $object ]]; then continue; fi

  size=$(stat -c "%s" "$object");
  (( total++ ))
  
  if [[ $size -gt $2 ]]; then
    printf 'BIG\t%s\t%d\n' "${object##*/}" "${size}"
    (( bigCount++ ))
  else
    continue
  fi
done

printf '%d of %d files are bigger than %d bytes' "${bigCount}" "${total}" "${2}"
exit 0
