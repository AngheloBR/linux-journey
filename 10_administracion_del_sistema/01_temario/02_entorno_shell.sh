#!/usr/bin/env bash
# =============================================================================
# 02_entorno_shell.sh
# Variables de entorno, PATH, .bashrc/.zshrc, aliases
# =============================================================================

# -----------------------------------------------------------------------------
# VARIABLES DE ENTORNO
# -----------------------------------------------------------------------------
echo "=== Variables de entorno del sistema ==="
echo ""

echo "--- Variables importantes ---"
printf "  %-20s %s\n" "PATH:"    "$PATH"
printf "  %-20s %s\n" "HOME:"    "$HOME"
printf "  %-20s %s\n" "USER:"    "$USER"
printf "  %-20s %s\n" "SHELL:"   "$SHELL"
printf "  %-20s %s\n" "LANG:"    "$LANG"
printf "  %-20s %s\n" "EDITOR:"  "${EDITOR:-no definido}"
printf "  %-20s %s\n" "TERM:"    "$TERM"
printf "  %-20s %s\n" "XDG_HOME:" "${XDG_CONFIG_HOME:-$HOME/.config}"
echo ""

echo "--- Ver todas con env ---"
env | sort | head -20
echo ""

# -----------------------------------------------------------------------------
# PATH — cómo funciona
# -----------------------------------------------------------------------------
echo "=== PATH ==="
cat << 'EOF'
PATH es la lista de directorios donde el shell busca ejecutables.
Separados por ":". El orden importa — el primero encontrado "gana".

VER PATH formateado:
  echo $PATH | tr ':' '\n'

AGREGAR AL PATH (en ~/.zshrc o ~/.bashrc):
  export PATH="$HOME/.local/bin:$PATH"    → agregar al inicio (prioridad alta)
  export PATH="$PATH:$HOME/.local/bin"    → agregar al final

VER QUÉ BINARIO SE USA:
  which python3        → ruta del binario que se ejecuta
  which -a python3     → todos los python3 en el PATH
  type comando         → tipo (built-in, alias, función, binario)
  command -v comando   → ruta, compatible POSIX
EOF
echo ""

echo "--- PATH actual formateado ---"
echo "$PATH" | tr ':' '\n' | nl
echo ""

# -----------------------------------------------------------------------------
# ARCHIVOS DE CONFIGURACIÓN DEL SHELL
# -----------------------------------------------------------------------------
echo "=== Archivos de configuración ==="
cat << 'EOF'
BASH:
  ~/.bashrc           → configuración para shells interactivos no-login
  ~/.bash_profile     → configuración para login shells
  ~/.bash_aliases     → aliases (a veces separado)
  ~/.bash_history     → historial de comandos
  /etc/bash.bashrc    → configuración global para todos los usuarios
  /etc/profile        → config global de login shells

ZSH:
  ~/.zshrc            → configuración principal
  ~/.zprofile         → login shell (como .bash_profile)
  ~/.zshenv           → siempre se carga (incluso en scripts)
  /etc/zsh/zshrc      → global

ORDEN DE CARGA (Bash, login shell):
  /etc/profile → ~/.bash_profile → ~/.bashrc

ORDEN DE CARGA (Zsh, interactivo):
  /etc/zsh/zshenv → ~/.zshenv → /etc/zsh/zprofile → ~/.zprofile
  → /etc/zsh/zshrc → ~/.zshrc

RECARGAR CONFIGURACIÓN:
  source ~/.zshrc     → recargar sin cerrar terminal
  . ~/.bashrc         → equivalente con punto
EOF
echo ""

# -----------------------------------------------------------------------------
# ALIASES Y FUNCIONES
# -----------------------------------------------------------------------------
echo "=== Aliases ==="
cat << 'EOF'
CREAR ALIAS:
  alias ll='ls -la'
  alias la='ls -la --color=auto'
  alias gs='git status'
  alias vim='nvim'

  # Para persistir: agregar en ~/.zshrc o ~/.bashrc

VER ALIASES:
  alias           → todos los aliases activos
  alias nombre    → valor de un alias específico

ELIMINAR ALIAS:
  unalias nombre

FUNCIONES (más potentes que aliases):
  mkcd() {
      mkdir -p "$1" && cd "$1"
  }

  extraer() {
      case "$1" in
          *.tar.gz)  tar -xzf "$1" ;;
          *.tar.bz2) tar -xjf "$1" ;;
          *.zip)     unzip "$1" ;;
          *.gz)      gunzip "$1" ;;
          *)         echo "Formato no soportado" ;;
      esac
  }
EOF
echo ""

echo "--- Aliases activos ---"
alias | head -15
