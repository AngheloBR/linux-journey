#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

echo "1. PATH formateado:"
echo "$PATH" | tr ':' '\n' | nl
echo ""

echo "2. Agregar \$HOME/bin al PATH (temporal):"
export PATH="$HOME/bin:$PATH"
echo "$PATH" | tr ':' '\n' | head -3
echo ""

echo "3. Función mkcd:"
mkcd() { mkdir -p "$1" && cd "$1"; }
mkcd /tmp/test_mkcd && echo "  En: $(pwd)"
cd ~ && rm -rf /tmp/test_mkcd
echo "  Limpiado."
echo ""

echo "4. Aliases útiles:"
alias ll='ls -la --color=auto'
alias la='ls -A'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
echo "  Aliases creados para esta sesión:"
alias | grep -E "^alias (ll|la|grep|\.\.|\.\.\.)"
echo ""

echo "5. EDITOR:"
echo "  EDITOR actual: ${EDITOR:-no definido}"
echo "  Para configurar en ~/.zshrc agregar:"
echo '  export EDITOR="nvim"'
echo ""

echo "6. Historial reciente:"
history | tail -10 2>/dev/null || \
    tail -10 ~/.zsh_history 2>/dev/null | sed 's/^[^;]*;//' || \
    tail -10 ~/.bash_history 2>/dev/null
echo ""

echo "7. Variables con PATH en el nombre:"
env | grep PATH
echo ""

echo "8. Aliases de administración:"
mkdir -p ~/.config
cat > ~/.config/aliases_lj << 'EOF'
# linux-journey — aliases de administración
alias sss='systemctl status'
alias ssr='sudo systemctl restart'
alias jlog='journalctl -f'
alias ports='ss -tlnp'
alias myip='ip -br addr'
alias dus='du -sh * | sort -rh | head -10'
alias lsof-ports='sudo lsof -i -P -n | grep LISTEN'
alias update='sudo pacman -Syu'
EOF
echo "  Aliases guardados en ~/.config/aliases_lj"
echo "  Para activar: source ~/.config/aliases_lj"
echo "  Para persistir: echo 'source ~/.config/aliases_lj' >> ~/.zshrc"
