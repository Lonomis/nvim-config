#!/usr/bin/env bash

folder=${1:-$(realpath ~/.ssh)}
pubreg='\.pub$'
keypubfile=()

declare -i keyfound=0

if [ ! -d "$folder" ]; then 
  echo "Error: $folder is not a directory" >&2
  exit 1
fi


for file in "$folder"/*.pub; do
  if [ -f "$file" ]; then
    keypubfile+=(${file%.pub})
  fi
done

for pubfile in "${keypubfile[@]}"; do 
  keyfilename=${pubfile##*/}.pub
  pubkeycontent=$(cat $folder/$keyfilename)
  keycolumn=$(echo "$pubkeycontent" | cut -d " " -f 1)
  keycomment=$(echo "$pubkeycontent" | cut -d " " -f 3-) 
  if [ -f $pubfile ]; then
    privatekeyfound="yes" 
  else
    privatekeyfound="no"
  fi
  keyfound+=1
  echo "${keyfilename%.pub}	$keycolumn	$keycomment	private: $privatekeyfound"
done

echo "Found $keyfound keys"
