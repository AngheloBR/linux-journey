#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"; RESET="\033[0m"

echo "1. Claves SSH existentes:"
ls -la ~/.ssh/ 2>/dev/null || echo "  ~/.ssh/ no existe"
echo ""

echo "2. Generar clave si no existe:"
if [[ ! -f ~/.ssh/id_ed25519 ]]; then
    ssh-keygen -t ed25519 -C "$(whoami)@$(hostname)" -f ~/.ssh/id_ed25519 -N ""
    echo "  Clave generada."
else
    echo "  Clave ya existe, omitiendo."
fi
echo ""

echo "3. Clave pública:"
cat ~/.ssh/id_ed25519.pub 2>/dev/null
echo ""

echo "4. Verificar permisos:"
dir_perm=$(stat -c "%a" ~/.ssh 2>/dev/null)
key_perm=$(stat -c "%a" ~/.ssh/id_ed25519 2>/dev/null)

[[ "$dir_perm" == "700" ]] && echo -e "  ${VERDE}[OK]${RESET} ~/.ssh/ permisos 700" || {
    echo -e "  ${ROJO}[FIX]${RESET} Corrigiendo ~/.ssh/ a 700"
    chmod 700 ~/.ssh
}

[[ "$key_perm" == "600" ]] && echo -e "  ${VERDE}[OK]${RESET} clave privada permisos 600" || {
    echo -e "  ${ROJO}[FIX]${RESET} Corrigiendo clave privada a 600"
    chmod 600 ~/.ssh/id_ed25519
}
echo ""

echo "5. ~/.ssh/config:"
if [[ -f ~/.ssh/config ]]; then
    echo "  Existe. Verificando sintaxis:"
    ssh -G localhost &>/dev/null && echo -e "  ${VERDE}[OK]${RESET} Sintaxis válida" || \
        echo -e "  ${ROJO}[WARN]${RESET} Error en la sintaxis"
    echo ""
    echo "  Hosts configurados:"
    grep "^Host " ~/.ssh/config | grep -v "\*" | awk '{print "  "$2}'
else
    echo "  ~/.ssh/config no existe."
fi
echo ""

echo "6. Fingerprint de la clave:"
ssh-keygen -lf ~/.ssh/id_ed25519.pub 2>/dev/null
echo ""
echo "  El fingerprint identifica de forma única la clave."
echo "  Se usa para verificar que te conectas al servidor correcto"
echo "  y que nadie está haciendo un ataque MITM."
