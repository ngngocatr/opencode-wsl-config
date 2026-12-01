#!/usr/bin/env bash
set -euo pipefail

dry_run=false
for argument in "$@"; do
  case "$argument" in
    --dry-run) dry_run=true ;;
    *) printf 'Unknown option: %s\n' "$argument" >&2; exit 2 ;;
  esac
done

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
backup_dir="${config_dir}.backup-$(date +%Y%m%d-%H%M%S)"

run() {
  if "$dry_run"; then
    printf '+ '; printf '%q ' "$@"; printf '\n'
  else
    "$@"
  fi
}

for command in git npm; do
  command -v "$command" >/dev/null 2>&1 || {
    printf 'Missing required command: %s\n' "$command" >&2
    exit 1
  }
done

if [ -e "$config_dir" ]; then
  run cp -a "$config_dir" "$backup_dir"
  printf 'Backup: %s\n' "$backup_dir"
fi

run mkdir -p "$config_dir"
run cp -a "$repo_dir/AGENTS.md" "$repo_dir/opencode.json" "$repo_dir/tui.json" "$repo_dir/package.json" "$repo_dir/.env.example" "$config_dir/"
run cp -a "$repo_dir/agents" "$repo_dir/skills" "$config_dir/"

if ! "$dry_run"; then
  (
    cd "$config_dir"
    npm install
  )
  if [ ! -d "$config_dir/plugins/opencode-vilao-provider/.git" ]; then
    mkdir -p "$config_dir/plugins"
    git clone https://github.com/jus1-c/opencode-vilao-provider.git "$config_dir/plugins/opencode-vilao-provider"
  fi
  (
    cd "$config_dir/plugins/opencode-vilao-provider"
    npm ci
    npm run build
  )
else
  printf '+ install npm dependencies and build Vilao provider plugin\n'
fi

printf 'Installed configuration at %s\n' "$config_dir"
printf 'Run: cd %s && opencode debug config\n' "$config_dir"
