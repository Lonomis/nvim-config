#!/usr/bin/env bash

. "$(dirname "$0")/lib.sh" || exit 1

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
  if is_up "$host"; then
    (( upCount++ ))
    printf 'UP\t%s\t%s\n' "${host}" "$(get_ttl "$host")"
  else
    (( downCount++ ))
    printf 'DOWN\t%s\n' "${host}"
  fi
done

echo "${upCount} up, ${downCount} down"

if [[ "${downCount}" -gt "0" ]]; then
  exit 1
else
  exit 0
fi
