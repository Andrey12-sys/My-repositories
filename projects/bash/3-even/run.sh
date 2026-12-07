#!/usr/bin/env bash
set -euo pipefail
read -r -p "Целое число: " n
[[ $n =~ ^-?(0|[1-9][0-9]*)$ ]] || exit 1
if (( n % 2 == 0 )); then echo "Чётное"; else echo "Нечётное"; fi
