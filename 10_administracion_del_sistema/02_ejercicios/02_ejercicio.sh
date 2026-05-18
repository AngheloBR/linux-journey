#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — Variables de entorno y shell
# =============================================================================

# INSTRUCCIONES:
#
# 1. Muestra tu PATH formateado, un directorio por línea con número:
#    echo $PATH | tr ':' '\n' | nl
#
# 2. Agrega $HOME/bin al PATH de forma temporal (solo para esta sesión):
#    export PATH="$HOME/bin:$PATH"
#    Verifica: echo $PATH | tr ':' '\n' | head -3
#
# 3. Crea una función útil "mkcd" que cree un directorio y entre a él:
#    mkcd() { mkdir -p "$1" && cd "$1"; }
#    Pruébala: mkcd /tmp/test_mkcd && pwd
#    Limpia: cd ~ && rm -rf /tmp/test_mkcd
#
# 4. Crea estos aliases útiles y pruébalos:
#    alias ll='ls -la --color=auto'
#    alias la='ls -A'
#    alias grep='grep --color=auto'
#    alias ..='cd ..'
#    alias ...='cd ../..'
#
# 5. ¿Cuál es tu EDITOR por defecto?
#    echo $EDITOR
#    Si está vacío, ¿cómo lo configurarías en ~/.zshrc?
#
# 6. Muestra las últimas 10 líneas de tu historial de comandos:
#    Zsh:  tail -10 ~/.zsh_history  o  history | tail -10
#    Bash: tail -10 ~/.bash_history o  history | tail -10
#
# 7. ¿Qué variables de entorno tienen "PATH" en su nombre?
#    env | grep PATH
#
# 8. Crea un archivo ~/.config/aliases_lj con 5 aliases útiles para
#    administración de Linux (del tipo que más uses).
#    Luego agrégalo a tu ~/.zshrc o ~/.bashrc:
#    echo "source ~/.config/aliases_lj" >> ~/.zshrc
#    (puedes revertirlo después si no quieres mantenerlos)
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
