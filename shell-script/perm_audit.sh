#!/usr/bin/env bash

declare -i probCount
probCount=0

folder=${1:-$HOME/.ssh}
checkingObject=""
fileStat=""
permission=""
owner=""
result=""

if [[ ! -e "$folder" ]]; then echo "Not exists: ${folder}" >&2; exit 1; fi
if [[ ! -d "$folder" ]]; then echo "Not a directory: ${folder}" >&2; exit 1; fi

echo "Checking ${folder}"

# Main folder line
checkingObject="${folder##*/}"
fileStat=$(stat -c "%a %U" "${folder}")
permission=$(echo "${fileStat}" | cut -d " " -f 1)
owner=$(echo "${fileStat}" | cut -d " " -f 2)

if [[ "${permission}" == "700" ]]; then
  result="ok"
else
  result="FIX (should be 700)"
  (( probCount++ ))
fi

echo "${checkingObject}	${permission}	${owner}	${result}"

for object in "${folder}"/*; do  
  if [[ ! -f "${object}" ]]; then continue; fi

  checkingObject="${object##*/}"
  fileStat=$(stat -c "%a %U" "${object}")
  permission=$(echo "${fileStat}" | cut -d " " -f 1)
  owner=$(echo "${fileStat}" | cut -d " " -f 2)
  ext="${checkingObject##*.}"

  if [[ "${ext}" == "pub" ]]; then
    result="ok (public file)"
  elif [[ "${checkingObject}" == "known_hosts" || "${checkingObject}" == "config" ]]; then
    result="ok (public file)"
  elif [[ ! "${permission}" == "600" ]]; then
    result="FIX (should be 600)"
    (( probCount++ ))
  else
    result="ok"
  fi

  echo "${checkingObject}	${permission}	${owner}	${result}" 
done

if [[ "${probCount}" -gt "0" ]]; then 
  echo "${probCount} problem(s) found" >&2; 
  exit 2;
else 
  echo "All good"; exit 0;
fi

