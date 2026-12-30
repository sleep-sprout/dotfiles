#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log() {
  printf '\n==> %s\n' "$*"
}

# 1. Nix のインストール確認
if ! command -v nix >/dev/null 2>&1; then
  log "Nix is not installed."
  echo "Install Determinate Nix first:"
  echo "https://docs.determinate.systems/"
  exit 1
fi

# 2. ローカル設定の生成
if [[ ! -f "${DOTFILES_DIR}/private.nix" ]]; then
  log "Generating private.nix"

  username="$(id -un)"

  # Linux ユーザー名・HOME に通常使われる文字を想定
  printf \
    '{ username = "%s"; }\n' \
    "${username}" \
    > "${DOTFILES_DIR}/private.nix"

  chmod 600 "${DOTFILES_DIR}/private.nix"
fi

# 実際の配置先を記録する（既存の private.nix もそのまま利用できる）
printf '%s' "${DOTFILES_DIR}" > "${DOTFILES_DIR}/.dotfiles-path"

# 3. Home Manager の適用
log "Applying Home Manager configuration"

hm_args=(
  switch
  -b "backup-$(date +%Y%m%d-%H%M%S)-$$"
  --flake "path:${DOTFILES_DIR}#default"
)

# 初回も2回目以降も flake.lock で固定された版の home-manager を使う
nix run "path:${DOTFILES_DIR}#home-manager" -- "${hm_args[@]}"

log "Setup completed."
