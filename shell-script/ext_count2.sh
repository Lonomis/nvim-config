#!/usr/bin/env bash

folder=${1:-$(pwd)}

find "${folder}" -type f -name "*.*" | rev | cut -d "." -f 1 | rev | sort | uniq -c

