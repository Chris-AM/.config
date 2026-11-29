#!/usr/bin/env bash
# bootstrap.sh — Setup completo en máquina nueva.
# Correr después de clonar ~/.config desde GitHub.
set -e

PORTFOLIO="$HOME/portfolio"

echo "==> Homebrew"
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$HOME/.config/Brewfile"

echo "==> oh-my-zsh"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
[[ -d "$ZSH_CUSTOM/themes/powerlevel10k" ]] || \
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
[[ -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]] || \
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
[[ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]] || \
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

echo "==> ~/.zshrc"
echo "source ~/.config/shell/zshrc" > "$HOME/.zshrc"

echo "==> ~/.gitconfig"
# git lee ~/.config/git/config de forma nativa (XDG). No se necesita ~/.gitconfig.
rm -f "$HOME/.gitconfig"

echo "==> portfolio"
mkdir -p "$PORTFOLIO"
[[ -d "$PORTFOLIO/personal_agent" ]] || \
  git clone git@github.com:Chris-AM/Gotoh.git "$PORTFOLIO/personal_agent"

echo "==> Claude Code settings"
mkdir -p "$HOME/.claude"
ln -sf "$HOME/.config/claude/settings.json" "$HOME/.claude/settings.json"

echo ""
echo "✅ Setup base completo."
echo ""
echo "Pasos manuales:"
echo "  1. Abre una nueva terminal para que tome el .zshrc"
echo "  2. cd ~/portfolio/personal_agent && uv sync"
echo "  3. Instala git hooks por proyecto: GOTOH_PROJECT=conectemos uv run python scripts/dev_flow.py setup-hooks --repo back"
