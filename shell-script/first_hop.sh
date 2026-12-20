#!/usr/bin/env bash

. $(dirname "$0")/lib.sh || exit 1

my_iface() {
  echo $(ip route | grep 'default' | cut -d ' ' -f 5)
  return 0
}

my_ip() {
  echo $(ip a | grep -E "${1}([^:]|$)" | rev | cut -d ' ' -f 6 | rev | cut -d '/' -f 1)
  return 0
}

my_mac() {
  echo $(ip a | grep --after-context 1 "$1" | grep 'link/ether' | rev | cut -d ' ' -f 3 | rev)
  return 0
}

gateway_ip() {
  echo $(ip route | grep 'default via' | cut -d ' ' -f 3)
  return 0
}

gateway_mac() { 
  if is_up "$1"; then 
    echo $(ip neigh | grep "$1" | cut -d ' ' -f 5)
    return 0
  else
    echo "Gateway IP: ${1} cannot be reached">&2
    return 1
  fi
}

host_ip() {

  if ping -c 1 "$1" >/dev/null 2>/dev/null; then
    echo $(ping -c 1 "${1}" | grep -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | uniq)
    return 0
  else
    echo $(ping -c 1 "${1}")>&2;
    return 1;
  fi
}

numArgs="$#"
scriptName="$0"
gatewayIP=$(gateway_ip)

if [[ $# -eq "0" ]]; then echo "Usage: ${0##*/} HOST...">&2; exit 1; fi
if ! gateway_mac "$gatewayIP" >/dev/null ; then exit 1; fi
  
printf "=======================================================\n"

while [[ $# -ne "0" ]]; do

  if ! host_ip "$1" >/dev/null; then exit 1; fi
  
  gatewayMac=$(gateway_mac "$gatewayIP")
  myMac=$(my_mac $(my_iface))
  myIP=$(my_ip $(my_iface))
  hostIP=$(host_ip "$1")
  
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

exit 0
