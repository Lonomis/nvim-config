#!/usr/bin/env bash

folder=${1:-$(realpath ~/.ssh)}
pubreg='\.pub$'
keyprifile=()

declare -i keyfound=0

if [ ! -d "$folder" ]; then 
  echo "Error: $folder is not a directory" >&2
  exit 1
fi


for file in "$folder"/*.pub; do
  if [ -f "$file" ]; then
    keyprifile+=("${file%.pub}")
  fi
done

for prifile in "${keyprifile[@]}"; do 
  warn=""
  keyfilename=${prifile##*/}.pub
  pubkeycontent=$(cat "$folder/$keyfilename")
  keycolumn=$(echo "$pubkeycontent" | cut -d " " -f 1)
  keycomment=$(echo "$pubkeycontent" | cut -d " " -f 3-)   

  if [ -f "$prifile" ]; then
    privatekeyfound="yes" 
    keypermission=$(stat -c %a "$prifile")
    if [ "$keypermission" != "600" ]; then
      warn="warning: permissions are $keypermission, should be 600"
    fi
  else
    privatekeyfound="no"
  fi
  keyfound+=1
  echo "${keyfilename%.pub}	$keycolumn	$keycomment	private: $privatekeyfound ${warn}"
done

echo "Found $keyfound keys"
