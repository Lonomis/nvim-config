#!/usr/bin/env bash

folder=${1:-$(pwd)}

if [[ ! -d "${folder}" ]]; then echo "Not a valid directory: ${folder}">&2; exit 1; fi

find "${folder}" -maxdepth 1 -type f -name "[!.]*.*" | rev | cut -d "." -f 1 | rev | sort | uniq -c | sort -rn

