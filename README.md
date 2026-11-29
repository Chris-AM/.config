# ~/.config

Configuración del entorno de desarrollo. Clonado en `~/.config/`.

Repo: `git@github.com:Chris-AM/.config.git`

---

## Setup en máquina nueva

```bash
# 1. Instalar Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. Clonar este repo
git clone git@github.com:Chris-AM/.config.git ~/.config

# 3. Correr bootstrap
bash ~/.config/bootstrap.sh
```

El script instala Homebrew packages, oh-my-zsh, plugins, symlinks, crontab y repos. Termina con una lista de credenciales a completar manualmente.

---

## Estructura relevante

```
~/.config/
├── shell/
│   ├── zshrc          ← fuente real de ~/.zshrc
│   └── p10k.zsh       ← tema Powerlevel10k
├── git/
│   └── config         ← git global (leído nativamente por XDG)
├── gotoh/
│   ├── bin/gotoh      ← script gotoh en PATH
│   └── crontab.txt    ← crons de Gotoh
├── claude/
│   └── settings.json  ← Claude Code
├── nvim/              ← LazyVim
├── yabai/             ← tiling WM
├── skhd/              ← atajos de teclado
├── Brewfile           ← paquetes Homebrew
└── bootstrap.sh       ← setup completo
```

---

## Requisitos previos al clone

### Homebrew path (Apple Silicon)
```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> /Users/[username]/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### iTerm2
```bash
brew install --cask iterm2
```

### Colores iTerm2 (coolnight)
```bash
curl https://raw.githubusercontent.com/josean-dev/dev-environment-files/main/coolnight.itermcolors \
  --output ~/Downloads/coolnight.itermcolors
```
Importar en iTerm2 → Profiles → Colors.

### Yabai: configuración de macOS
1. Abrir ~7 escritorios
2. Keyboard → Shortcuts → Mission Control → activar Ctrl+1…7
3. System Settings → Accessibility → Display → Reduce Motion: ON
4. Desktop & Dock → Mission Control → desactivar "Rearrange Spaces Automatically"
5. Instalar: `brew install koekeishiya/formulae/yabai koekeishiya/formulae/skhd`
