#!/usr/bin/env bash

. "$(dirname "$0")/lib.sh" || exit 1

my_iface() {
  local iface
  iface=$(ip route | grep 'default' | cut -d ' ' -f 5)
  
  if [[ -z $iface ]]; then
    echo "No interface found">&2
    return 1
  else
    echo "$iface"
    return 0
  fi
}

my_ip() {
  local ip
  local ipINET

  ipINET=$(ip a show "$1" | grep -o 'inet [0-9.]*')
  ip=${ipINET#inet }
  
  if [[ -z $ip ]]; then
    echo "No IP found">&2
    return 1
  else
    echo "$ip"
    return 0
  fi
}

my_mac() {
  local mac
  mac=$(ip a show "$1" | grep 'link/ether' | rev | cut -d ' ' -f 3 | rev)

  if [[ -z $mac ]]; then
    echo "No mac found">&2
    return 1
  else 
    echo "$mac"
    return 0
  fi
}

gateway_ip() {
  local ip
  ip=$(ip route | grep 'default via' | cut -d ' ' -f 3)
  
  if [[ -z $ip ]]; then
    echo "No gateway ip">&2
    return 1
  else
    echo "$ip"
    return 0
  fi
}

gateway_mac() { 
  local mac

  is_up "$1"
  mac=$(ip neigh show "$1" | cut -d ' ' -f 5)
  
  if [[ -z $mac ]]; then 
    echo "Gateway IP: ${1} cannot be reached">&2
    return 1
  else
    echo "$mac"
    return 0
  fi
}

host_ip() {
  local ip
  local ipLineWithTail
  local ipLine
  
  ipLine=$(ping -c 1 "$1" 2>/dev/null | head -n 1)
  ipLineWithTail=${ipLine#*(}
  ip=${ipLineWithTail%%)*}
  
  if [[ -z $ip ]]; then
    return 1
  else
    echo "${ip}"
    return 0
  fi
}

if [[ $# -eq "0" ]]; then echo "Usage: ${0##*/} HOST...">&2; exit 1; fi
if ! gatewayIP="$(gateway_ip)"; then exit 1; fi
if ! gatewayMac="$(gateway_mac "$gatewayIP")"; then exit 1; fi
if ! gatewayIFace="$(my_iface)"; then exit 1; fi
if ! myMac="$(my_mac "$gatewayIFace")"; then exit 1; fi
if ! myIP="$(my_ip "$gatewayIFace")"; then exit 1; fi

declare -i error
error=0

printf "=======================================================\n" 

while [[ $# -ne "0" ]]; do

  if ! hostIP=$(host_ip "$1"); then
    echo "No IP address found: ${1}">&2
    printf "=======================================================\n" 
    (( error++ ))
    shift
    continue
  fi
  
  printf "First frame for a request to %s\n" "$1"
  printf "\n"
  printf "L2 Data Link\tsrc MAC\t%s\t(maker prefix %s)\n" "${myMac}" "${myMac:0:8}"
  printf "            \tdst MAC\t%s\t(gateway %s,maker prefix %s)\n" "${gatewayMac}" "${gatewayIP}" "${gatewayMac:0:8}"
  printf "L3 Network  \tsrc IP\t%s\n" "${myIP}" 
  printf "            \tdst IP\t%s\t(%s)\n" "${hostIP}" "${1}"
  printf "L4 Transport\tsrc port random, dst port 443 (https)\n"
  printf "\n"
  printf "At the next hop the MACs change. The IPs stay the same.\n"
  printf "=======================================================\n"

  shift
done

if [[ $error -eq "0" ]]; then
  exit 0
else
  exit 1
fi
