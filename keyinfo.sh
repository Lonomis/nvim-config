#!/usr/bin/env bash

folder=${1:-$(realpath ~/.ssh)}
pubreg='.pub$'
keypubfile=()

declare -i keyfound=0

if [ ! -d "$folder" ]; then 
  echo "Error: $folder is not a directory" >&2
  exit 1
fi


for file in $(ls -FA $folder); do
  if [[ $file =~ $pubreg ]]; 
    then
      keypubfile+=("${file%.pub}")
  fi
done

for pubfile in "${keypubfile[@]}"; do 
  keyfilename=${pubfile}.pub
  keycolumn=$(cat $folder/$keyfilename | cut -d " " -f 1)
  keycomment=$(cat $folder/$keyfilename | cut -d " " -f 3-) 
  if [ -f $folder/$pubfile ]; then
    privatekeyfound="yes" 
  else
    privatekeyfound="no"
  fi
  keyfound+=1
  echo "${keyfilename%.pub}	$keycolumn	$keycomment	private: $privatekeyfound"
done

echo "Found $keyfound keys"
