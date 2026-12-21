#!/usr/bin/env bash

folder=${1:-$(pwd)}
dateReg="[0-9]{4}-[0-9]{2}-[0-9]{2}"
declare -A kindCount
declare -i totalFile
otherFiles=()

if [[ ! -d "$folder" ]]; then echo "Not a directory: ${folder}" >&2; exit 1; fi

totalFile=0

for file in "${folder}"/*; do
  if [[ -d "$file" ]]; then continue; fi
  if [[ ! -f "$file" ]]; then continue; fi
  (( totalFile++ ))
  
  fileName="${file##*/}"
  if [[ "${fileName}" =~ ${dateReg} ]]; then (( kindCount["dated"]++ )); continue; fi
  
  case "${fileName}" in
    *.sh) (( kindCount["script"]++ )) ;;
    *.md) (( kindCount["notes"]++ )) ;;
    *.bak) (( kindCount["backup"]++ )) ;;
    *) (( kindCount["other"]++ )); otherFiles+=("${fileName}"); ;;
  esac
  
done

for count in "${!kindCount[@]}"; do
  echo "${count}: ${kindCount[$count]}"
done

if [[ "${kindCount["other"]}" -ne "0" ]]; then
  echo "Other files:"
  for otherFile in "${otherFiles[@]}"; do
    echo "$otherFile"
done
fi

echo "Total files: ${totalFile}"
