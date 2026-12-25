#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_ROOT="${HOME}/.config/devconfig-backups/${STAMP}"

backup_file() {
  local dest="$1"
  if [[ -e "$dest" || -L "$dest" ]]; then
    local backup="${BACKUP_ROOT}/${dest#${HOME}/}"
    mkdir -p "$(dirname "$backup")"
    cp -a "$dest" "$backup"
  fi
}

install_file() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  backup_file "$dest"
  install -m 0644 "$src" "$dest"
}

install_tree() {
  local src="$1"
  local dest="$2"
  mkdir -p "$dest"
  while IFS= read -r -d '' file; do
    local rel="${file#"$src"/}"
    [[ "$(basename "$rel")" == ".gitkeep" ]] && continue
    local target="${dest}/${rel}"
    mkdir -p "$(dirname "$target")"
    backup_file "$target"
    install -m 0644 "$file" "$target"
  done < <(find "$src" -type f -print0)
}

OPENCODE_DIR="${HOME}/.config/opencode"

install_file "${REPO_ROOT}/herdr/config.toml" "${HOME}/.config/herdr/config.toml"
install_file "${REPO_ROOT}/codex/config.toml" "${HOME}/.codex/config.toml"

# Keep a single active global OpenCode config at opencode.jsonc.
if [[ -e "${OPENCODE_DIR}/opencode.json" || -L "${OPENCODE_DIR}/opencode.json" ]]; then
  backup_file "${OPENCODE_DIR}/opencode.json"
  rm -f "${OPENCODE_DIR}/opencode.json"
fi
install_file "${REPO_ROOT}/opencode/opencode.jsonc" "${OPENCODE_DIR}/opencode.jsonc"
install_file "${REPO_ROOT}/opencode/dcp.jsonc" "${OPENCODE_DIR}/dcp.jsonc"

for dir in agents commands skills plugins; do
  install_tree "${REPO_ROOT}/opencode/${dir}" "${OPENCODE_DIR}/${dir}"
done

if [[ -d "$BACKUP_ROOT" ]]; then
  echo "Installed devconfig. Previous files backed up to: ${BACKUP_ROOT}"
else
  echo "Installed devconfig. No existing files required backup."
fi
