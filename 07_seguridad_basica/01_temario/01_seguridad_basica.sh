#!/usr/bin/env bash
# =============================================================================
# 01_seguridad_basica.sh
# Seguridad básica en Linux — superficie de ataque, buenas prácticas
# =============================================================================

# -----------------------------------------------------------------------------
# PRINCIPIOS FUNDAMENTALES
# -----------------------------------------------------------------------------
echo "=== Principios de seguridad en Linux ==="
cat << 'EOF'
1. MÍNIMO PRIVILEGIO
   Cada proceso/usuario tiene solo los permisos que necesita.
   No trabajar como root a menos que sea necesario.
   sudo comando → solo para lo que se necesita.

2. SUPERFICIE DE ATAQUE MÍNIMA
   Desinstalar software que no se usa.
   Cerrar puertos que no se necesitan.
   Deshabilitar servicios innecesarios.

3. DEFENSA EN PROFUNDIDAD
   Múltiples capas de seguridad.
   Si una falla, las otras contienen el daño.

4. AUDITORÍA Y MONITOREO
   Saber qué está pasando en el sistema.
   Logs, alertas, revisión periódica.

5. ACTUALIZACIONES
   Los exploits más usados apuntan a vulnerabilidades conocidas y sin parchar.
   Actualizar regularmente es la medida más efectiva.
EOF
echo ""

# -----------------------------------------------------------------------------
# SUPERFICIE DE ATAQUE — qué revisar
# -----------------------------------------------------------------------------
echo "=== Revisar superficie de ataque ==="
echo ""

echo "--- Puertos abiertos ---"
ss -tlnp 2>/dev/null
echo ""

echo "--- Servicios habilitados al arranque ---"
systemctl list-unit-files --type=service --state=enabled --no-pager 2>/dev/null | head -20
echo ""

echo "--- Usuarios con shell válida ---"
grep -v "/nologin\|/false" /etc/passwd | awk -F: '{print $1, $7}'
echo ""

echo "--- Usuarios con UID 0 (root) ---"
awk -F: '$3 == 0 {print $1}' /etc/passwd
echo ""

echo "--- Archivos SUID (potencial escalada de privilegios) ---"
find /usr/bin /usr/sbin /bin /sbin -perm -4000 2>/dev/null | head -10
echo ""

# -----------------------------------------------------------------------------
# BUENAS PRÁCTICAS DE CONFIGURACIÓN
# -----------------------------------------------------------------------------
echo "=== Buenas prácticas ==="
cat << 'EOF'
CONTRASEÑAS:
  /etc/login.defs         → política de contraseñas
  chage -l usuario        → ver expiración de contraseña
  chage -M 90 usuario     → expirar cada 90 días
  passwd -l usuario       → bloquear cuenta

UMASK SEGURO:
  umask 027               → archivos: 640, dirs: 750
  umask 077               → archivos: 600, dirs: 700 (más restrictivo)

PERMISOS DE ARCHIVOS CRÍTICOS:
  /etc/passwd    → 644 (lectura pública, solo root escribe)
  /etc/shadow    → 600 o 640 (solo root)
  /etc/sudoers   → 440 (solo lectura para root/wheel)
  ~/.ssh/        → 700
  ~/.ssh/authorized_keys → 600

LIMITAR SU:
  En /etc/pam.d/su:
  auth required pam_wheel.so   → solo grupo wheel puede usar su

DESHABILITAR ROOT SSH:
  En /etc/ssh/sshd_config:
  PermitRootLogin no
  PasswordAuthentication no    → solo claves SSH
EOF
echo ""

# -----------------------------------------------------------------------------
# VERIFICACIONES RÁPIDAS
# -----------------------------------------------------------------------------
echo "=== Verificaciones de seguridad rápidas ==="

echo "--- /etc/passwd tiene solo root con UID 0 ---"
root_count=$(awk -F: '$3 == 0' /etc/passwd | wc -l)
if [[ "$root_count" -eq 1 ]]; then
    echo -e "  \033[32m[OK]\033[0m Solo root tiene UID 0"
else
    echo -e "  \033[31m[WARN]\033[0m $root_count usuarios con UID 0"
fi

echo "--- /etc/shadow tiene permisos correctos ---"
shadow_perms=$(stat -c "%a" /etc/shadow 2>/dev/null)
if [[ "$shadow_perms" == "640" || "$shadow_perms" == "600" ]]; then
    echo -e "  \033[32m[OK]\033[0m /etc/shadow tiene permisos $shadow_perms"
else
    echo -e "  \033[33m[WARN]\033[0m /etc/shadow tiene permisos $shadow_perms"
fi

echo "--- SSH config (si existe) ---"
if [[ -f /etc/ssh/sshd_config ]]; then
    root_login=$(grep "^PermitRootLogin" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
    pw_auth=$(grep "^PasswordAuthentication" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
    printf "  PermitRootLogin:        %s\n" "${root_login:-no configurado}"
    printf "  PasswordAuthentication: %s\n" "${pw_auth:-no configurado}"
fi
