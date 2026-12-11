#!/usr/bin/env bash

numArgs="$#"
hostLists=()
upCount=0
downCount=0

fillHostLists() {  
  if [[ "$numArgs" -eq "0" ]]; then
    hostLists+=("google.com")
    hostLists+=("1.1.1.1")
    hostLists+=("example.invalid")
  else
    while [[ "$#" -ne "0" ]]; do
      hostLists+=("$1")
      shift
    done
  fi
}

fillHostLists "$@"

for host in "${hostLists[@]}"; do
  out=$(ping -c 1 -W 2 "${host}" 2>&1)

  if [[ "$?" -ne "0" ]]; then
    (( downCount++ ))
    printf "DOWN\t${host}\n"
  else
    ttl=$(echo "$out" | grep -oE "ttl=[0-9]*")
    (( upCount++ ))
    printf "UP\t${host}\t${ttl}\n"
  fi
done

echo "${upCount} up, ${downCount} down"

if [[ "${downCount}" -gt "0" ]]; then
  exit 1
else
  exit 0
fi
