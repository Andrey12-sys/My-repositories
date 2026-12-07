#!/usr/bin/env bash
set -euo pipefail
[[ $# == 1 && $1 =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]] || exit 1
curl -fsSL "https://api.github.com/repos/$1" | jq '{name,stargazers_count,forks_count,open_issues_count}'
