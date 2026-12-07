#!/usr/bin/env bash
set -euo pipefail
read -r -p "Имя: " name
printf "Привет, %s!\n" "${name:-гость}"
