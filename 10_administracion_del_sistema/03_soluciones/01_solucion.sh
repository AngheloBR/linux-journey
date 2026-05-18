#!/usr/bin/env bash
# =============================================================================
# 01_solucion.sh
# Solución — Ejercicio 1
# =============================================================================

GESTOR=""
command -v pacman &>/dev/null && GESTOR="pacman"
command -v apt    &>/dev/null && GESTOR="apt"
command -v dnf    &>/dev/null && GESTOR="dnf"

echo "Gestor: $GESTOR"
echo ""

echo "1. Total de paquetes instalados:"
case "$GESTOR" in
    pacman) pacman -Q | wc -l ;;
    apt)    dpkg -l | grep "^ii" | wc -l ;;
    dnf)    dnf list installed 2>/dev/null | grep -v "^Installed" | wc -l ;;
esac
echo ""

echo "2. Paquetes instalados explícitamente:"
case "$GESTOR" in
    pacman) pacman -Qe | wc -l ;;
    apt)    apt-mark showmanual 2>/dev/null | wc -l ;;
esac
echo ""

echo "3. Paquetes huérfanos:"
case "$GESTOR" in
    pacman)
        huerfanos=$(pacman -Qdt 2>/dev/null)
        if [[ -n "$huerfanos" ]]; then
            echo "$huerfanos"
            echo "  Para eliminar: sudo pacman -Rns \$(pacman -Qtdq)"
        else
            echo "  No hay huérfanos"
        fi ;;
    apt)
        apt list --auto-removable 2>/dev/null | grep -v "^Listing"
        echo "  Para eliminar: sudo apt autoremove" ;;
esac
echo ""

echo "4. Caché de paquetes:"
case "$GESTOR" in
    pacman) du -sh /var/cache/pacman/pkg/ 2>/dev/null ;;
    apt)    du -sh /var/cache/apt/ 2>/dev/null ;;
esac
echo ""

echo "5. Buscar htop:"
case "$GESTOR" in
    pacman) pacman -Ss htop 2>/dev/null | head -4 ;;
    apt)    apt-cache show htop 2>/dev/null | grep -E "^Package|^Version|^Installed" | head -3 ;;
esac
echo ""

echo "6. Info de bash:"
case "$GESTOR" in
    pacman) pacman -Qi bash 2>/dev/null | grep -E "^Name|^Version|^Installed Size" ;;
    apt)    dpkg -l bash 2>/dev/null | grep "^ii" ;;
esac
echo ""

echo "7. Paquete de /usr/bin/ssh:"
case "$GESTOR" in
    pacman) pacman -Qo /usr/bin/ssh 2>/dev/null ;;
    apt)    dpkg -S /usr/bin/ssh 2>/dev/null ;;
esac
echo ""

echo "8. Top 10 paquetes más grandes:"
case "$GESTOR" in
    pacman)
        pacman -Qi 2>/dev/null | awk '
            /^Name/ {name=$3}
            /^Installed Size/ {print $4$5, name}
        ' | sort -rh | head -10 ;;
    apt)
        dpkg-query -Wf '${Installed-Size}\t${Package}\n' 2>/dev/null | \
            sort -rn | head -10 | awk '{printf "%s KB\t%s\n", $1, $2}' ;;
esac
