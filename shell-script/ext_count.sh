#!/usr/bin/env bash

folder=${1:-$(pwd)}
declare -A fileCount

if [ ! -e "$folder" ]; then echo "${folder} does not exist" >&2; exit 1; fi
if [ ! -d "$folder" ]; then echo "${folder} is not a folder" >&2; exit 1; fi

for file in "$folder"/*; do
  if [ ! -f "$file" ]; then continue; fi
  fileName="${file##*/}"
  fileExt="${fileName##*.}"

  if [[ "$fileName" == *.* ]]; then 
    if [[ -n "$fileExt" ]]; then
      (( fileCount["$fileExt"]++ ))
    else
      (( fileCount["no extension"]++ ))
    fi
  else
    (( fileCount["no extension"]++ ))
  fi
done

for extension in "${!fileCount[@]}"; do
  echo "$extension: ${fileCount["$extension"]}"
done
