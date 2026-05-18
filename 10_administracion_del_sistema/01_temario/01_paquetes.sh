#!/usr/bin/env bash
# =============================================================================
# 01_paquetes.sh
# Gestión de paquetes — pacman, apt, dnf
# =============================================================================

# -----------------------------------------------------------------------------
# GESTORES DE PAQUETES POR DISTRO
# -----------------------------------------------------------------------------
echo "=== Gestores de paquetes ==="
echo ""

# Detectar el gestor disponible
if command -v pacman &>/dev/null; then
    GESTOR="pacman"
elif command -v apt &>/dev/null; then
    GESTOR="apt"
elif command -v dnf &>/dev/null; then
    GESTOR="dnf"
else
    GESTOR="desconocido"
fi

echo "Gestor detectado: $GESTOR"
echo ""

# -----------------------------------------------------------------------------
# PACMAN — Arch, CachyOS, Manjaro
# -----------------------------------------------------------------------------
cat << 'EOF'
=== PACMAN (Arch / CachyOS / Manjaro) ===

ACTUALIZAR:
  sudo pacman -Syu              → actualizar todo el sistema
  sudo pacman -Sy               → solo sincronizar repos (sin actualizar)
  sudo pacman -Su               → solo actualizar (sin sincronizar)

INSTALAR:
  sudo pacman -S paquete        → instalar
  sudo pacman -S paquete1 paquete2  → instalar múltiples
  sudo pacman -U archivo.pkg    → instalar desde archivo local

ELIMINAR:
  sudo pacman -R paquete        → eliminar paquete
  sudo pacman -Rs paquete       → eliminar + dependencias huérfanas
  sudo pacman -Rns paquete      → + archivos de config

BUSCAR:
  pacman -Ss patron             → buscar en repos
  pacman -Qs patron             → buscar en paquetes instalados
  pacman -Si paquete            → info de paquete en repos
  pacman -Qi paquete            → info de paquete instalado

LISTAR:
  pacman -Q                     → todos los paquetes instalados
  pacman -Qe                    → instalados explícitamente
  pacman -Qd                    → dependencias (instaladas implícitamente)
  pacman -Qdt                   → huérfanos (dependencias ya no necesarias)

LIMPIAR CACHÉ:
  sudo pacman -Sc               → eliminar paquetes no instalados del caché
  sudo pacman -Scc              → eliminar todo el caché

PARU (AUR helper):
  paru -Syu                     → actualizar + AUR
  paru -S paquete-aur           → instalar desde AUR
EOF
echo ""

# -----------------------------------------------------------------------------
# APT — Debian, Ubuntu, Kali
# -----------------------------------------------------------------------------
cat << 'EOF'
=== APT (Debian / Ubuntu / Kali) ===

ACTUALIZAR:
  sudo apt update               → actualizar lista de paquetes
  sudo apt upgrade              → actualizar paquetes instalados
  sudo apt full-upgrade         → actualizar con resolución de dependencias
  sudo apt dist-upgrade         → actualización de distribución

INSTALAR:
  sudo apt install paquete
  sudo apt install paquete1 paquete2

ELIMINAR:
  sudo apt remove paquete       → eliminar (conserva configs)
  sudo apt purge paquete        → eliminar + configs
  sudo apt autoremove           → eliminar dependencias huérfanas

BUSCAR:
  apt search patron
  apt show paquete              → info detallada

LISTAR:
  dpkg -l                       → todos los paquetes instalados
  apt list --installed          → instalados
  apt list --upgradeable        → actualizables

LIMPIAR:
  sudo apt clean                → limpiar caché de paquetes descargados
  sudo apt autoclean            → limpiar paquetes obsoletos del caché
EOF
echo ""

# -----------------------------------------------------------------------------
# DNF — Fedora, RHEL, CentOS
# -----------------------------------------------------------------------------
cat << 'EOF'
=== DNF (Fedora / RHEL / CentOS) ===

ACTUALIZAR:
  sudo dnf update               → actualizar todo
  sudo dnf check-update         → ver qué hay para actualizar

INSTALAR:
  sudo dnf install paquete
  sudo dnf groupinstall "Development Tools"

ELIMINAR:
  sudo dnf remove paquete
  sudo dnf autoremove           → huérfanos

BUSCAR:
  dnf search patron
  dnf info paquete

LIMPIAR:
  sudo dnf clean all
EOF
echo ""

echo "--- Paquetes instalados en este sistema ---"
case "$GESTOR" in
    pacman) echo "Total: $(pacman -Q | wc -l) paquetes" ;;
    apt)    echo "Total: $(dpkg -l | grep "^ii" | wc -l) paquetes" ;;
    dnf)    echo "Total: $(dnf list installed 2>/dev/null | wc -l) paquetes" ;;
esac
