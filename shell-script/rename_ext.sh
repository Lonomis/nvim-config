#!/usr/bin/env bash

argsMsg="Usage: $0 [-n] <folder> <old_ext> <new_ext>"
declare -i dryRun

if [[ "$1" == "-n" ]]; then (( dryRun++ )); shift; fi
if [ "$#" -ne 3 ]; then echo "$argsMsg" >&2; exit 1; fi

folder="$1"
oldExt="$2"
newExt="$3"

if [ ! -e "$folder" ]; then echo "${folder} does not exist" >&2; exit 1; fi
if [ ! -d "$folder" ]; then echo "${folder} is not a directory" >&2; exit 1; fi

for file in "${folder}"/*; do
  if [[ "$file" != *.* ]]; then continue; fi
  if [[ ! -f "$file" ]]; then continue; fi
  fileName="${file##*/}"
  fileExt="${file##*.}"
  fileWithoutExt="${fileName%.*}"
  fileNewExt="${fileWithoutExt}.$newExt"

  if [[ "$fileExt" == "$oldExt" ]]; then
    if [ -e "${folder}/${fileNewExt}" ]; then echo "${fileNewExt} is already exists" >&2; continue; fi
    if [[ "$dryRun" == "1" ]]; then echo "$fileName -> ${fileNewExt}"; continue; fi
    mv "$file" "${file%.*}.$newExt" && echo "${fileName} -> ${fileNewExt}";
  fi
done
