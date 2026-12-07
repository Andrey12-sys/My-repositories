#!/usr/bin/env bash
set -euo pipefail
[[ $# == 2 && -d $1 ]] || { echo "Укажите каталог и расширение"; exit 1; }
find "$1" -type f -name "*.$2" -print
