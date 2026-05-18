#!/usr/bin/env bash
# =============================================================================
# 02_usuarios_grupos.sh
# Usuarios y grupos en Linux
# =============================================================================

# -----------------------------------------------------------------------------
# ARCHIVOS CLAVE
# -----------------------------------------------------------------------------
echo "=== /etc/passwd — usuarios del sistema ==="
echo "Formato: usuario:x:UID:GID:comentario:home:shell"
echo ""
head -5 /etc/passwd
echo "..."
echo ""
echo "Tu entrada:"
grep "^$(whoami):" /etc/passwd
echo ""

echo "=== /etc/shadow — contraseñas hasheadas (solo root) ==="
echo "Formato: usuario:hash:ultimo_cambio:min:max:warn:inactivo:expira"
echo "(requiere sudo para leer)"
echo ""

echo "=== /etc/group — grupos del sistema ==="
echo "Formato: grupo:x:GID:miembros"
echo ""
head -5 /etc/group
echo "..."
echo ""
echo "Tus grupos:"
groups
echo ""

# -----------------------------------------------------------------------------
# INFORMACIÓN DEL USUARIO ACTUAL
# -----------------------------------------------------------------------------
echo "=== Info del usuario actual ==="
printf "  %-12s %s\n" "Usuario:"  "$(whoami)"
printf "  %-12s %s\n" "UID:"      "$(id -u)"
printf "  %-12s %s\n" "GID:"      "$(id -g)"
printf "  %-12s %s\n" "Grupos:"   "$(id -Gn)"
printf "  %-12s %s\n" "Home:"     "$HOME"
printf "  %-12s %s\n" "Shell:"    "$SHELL"
echo ""

# -----------------------------------------------------------------------------
# GESTIÓN DE USUARIOS (requiere root)
# -----------------------------------------------------------------------------
echo "=== Comandos de gestión de usuarios ==="
cat << 'EOF'
CREAR USUARIO:
  sudo useradd -m -s /bin/bash -c "Nombre Completo" usuario
    -m  → crear directorio home
    -s  → shell por defecto
    -c  → comentario/nombre completo
    -G  → grupos adicionales: -G sudo,docker

  sudo passwd usuario              → asignar contraseña

MODIFICAR USUARIO:
  sudo usermod -aG sudo usuario    → agregar a grupo sudo
  sudo usermod -s /bin/zsh usuario → cambiar shell
  sudo usermod -L usuario          → bloquear cuenta
  sudo usermod -U usuario          → desbloquear cuenta

ELIMINAR USUARIO:
  sudo userdel usuario             → eliminar usuario
  sudo userdel -r usuario          → eliminar usuario + home

VER USUARIOS:
  cat /etc/passwd                  → todos los usuarios
  getent passwd                    → incluye LDAP/NIS
  lastlog                          → último login de cada usuario
  who                              → usuarios conectados ahora
  w                                → usuarios conectados con actividad
EOF
echo ""

# -----------------------------------------------------------------------------
# GESTIÓN DE GRUPOS (requiere root)
# -----------------------------------------------------------------------------
echo "=== Comandos de gestión de grupos ==="
cat << 'EOF'
CREAR GRUPO:
  sudo groupadd nombre_grupo

AGREGAR USUARIO A GRUPO:
  sudo usermod -aG grupo usuario   → -a es crucial (append, no reemplazar)
  sudo gpasswd -a usuario grupo    → alternativa

ELIMINAR USUARIO DE GRUPO:
  sudo gpasswd -d usuario grupo

CAMBIAR GRUPO PRIMARIO EN SESIÓN ACTUAL:
  newgrp nombre_grupo
EOF
echo ""

# -----------------------------------------------------------------------------
# SUDO
# -----------------------------------------------------------------------------
echo "=== sudo ==="
cat << 'EOF'
sudo ejecuta comandos como root (o como otro usuario).
Configuración en /etc/sudoers (editar solo con visudo).

Comandos útiles:
  sudo comando                  → ejecutar como root
  sudo -u usuario comando       → ejecutar como otro usuario
  sudo -l                       → ver qué puede hacer tu usuario con sudo
  sudo -i                       → shell interactiva como root
  sudo su -                     → cambiar a root

Entrada típica en /etc/sudoers:
  anghelo ALL=(ALL:ALL) ALL     → acceso total
  anghelo ALL=(ALL) NOPASSWD: /usr/bin/apt  → sin contraseña para apt
EOF

echo ""
echo "Tu acceso sudo:"
sudo -l 2>/dev/null | head -10 || echo "  (sin acceso sudo o no configurado)"
