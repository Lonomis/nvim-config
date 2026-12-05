#!/usr/bin/env bash

echo "Hi ${1:-$(whoami)}!"
echo "Today date is: $(date)"
echo "You are in: $(pwd)"
echo "File here are: $(ls | wc -l)"
