#!/usr/bin/env bash
set -euo pipefail
read -r -p "Два целых числа: " a b
[[ $a =~ ^-?(0|[1-9][0-9]*)$ && $b =~ ^-?(0|[1-9][0-9]*)$ ]] || { echo "Ошибка ввода"; exit 1; }
echo "$((a+b))"
