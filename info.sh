#!/usr/bin/env bash

echo "Hi ${1:-$(whoami)}!"
echo "Today date is $(date)"
echo "We are in $(pwd)"
echo "Files here are $(ls | wc -l)"
