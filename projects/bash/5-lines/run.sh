#!/usr/bin/env bash
set -euo pipefail
[[ $# == 1 && -f $1 ]] || { echo "Укажите файл"; exit 1; }
awk 'END {print NR}' "$1"
