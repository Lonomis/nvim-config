#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh" || exit 1;

declare -i probCount
probCount=0

folder=${1:-$HOME/.ssh}
checkingObject=""
fileStat=""
permission=""
owner=""
result=""

if [[ ! -e "$folder" ]]; then log_err "Not exists: ${folder}" >&2; exit 1; fi
if [[ ! -d "$folder" ]]; then log_err "Not a directory: ${folder}" >&2; exit 1; fi

log_info "Checking ${folder}"

printResult() { 
  if [[ $1 == ok* ]]; then
    log_info "$2" 
  else
    log_warn "$2"	
  fi
}

# Main folder line
checkingObject="${folder##*/}"
fileStat=$(stat -c "%a %U" "${folder}")
permission=$(echo "${fileStat}" | cut -d " " -f 1)
owner=$(echo "${fileStat}" | cut -d " " -f 2)

if [[ "${permission}" == "700" ]]; then
  result="ok"
else
  result="FIX (should be 700)"
  (( probCount++ ))
fi

printResult "${result}" "folder	${permission}	${owner}	${result}"

for object in "${folder}"/*; do  
  if [[ ! -f "${object}" ]]; then continue; fi

  checkingObject="${object##*/}"
  fileStat=$(stat -c "%a %U" "${object}")
  permission=$(echo "${fileStat}" | cut -d " " -f 1)
  owner=$(echo "${fileStat}" | cut -d " " -f 2)
  ext="${checkingObject##*.}"

  if [[ "${ext}" == "pub" ]]; then
    result="ok (public file)"
  elif [[ "${checkingObject}" == "known_hosts" || "${checkingObject}" == "config" ]]; then
    result="ok (public file)"
  elif [[ "${permission}" != "600" ]]; then
    result="FIX (should be 600)"
    (( probCount++ ))
  else
    result="ok"
  fi

  printResult "${result}" "${checkingObject}	${permission}	${owner}	${result}"
done

if (( probCount > 0 )); then 
  log_warn "${probCount} problem(s) found" >&2; 
  exit 2;
else 
  log_info "All good"; exit 0;
fi

