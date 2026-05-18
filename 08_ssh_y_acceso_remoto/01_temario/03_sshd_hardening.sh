#!/usr/bin/env bash
# =============================================================================
# 03_sshd_hardening.sh
# Hardening del servidor SSH — sshd_config
# =============================================================================

# -----------------------------------------------------------------------------
# /etc/ssh/sshd_config
# -----------------------------------------------------------------------------
echo "=== Configuración del servidor SSH ==="
echo ""

if [[ -f /etc/ssh/sshd_config ]]; then
    echo "--- Config actual (sin comentarios) ---"
    grep -v "^#\|^$" /etc/ssh/sshd_config | head -30
    echo ""
fi

cat << 'EOF'
CONFIGURACIÓN SEGURA RECOMENDADA (/etc/ssh/sshd_config):

# Protocolo y puerto
Port 22                         # cambiar a puerto no estándar (ej: 2222)
Protocol 2                      # solo SSHv2

# Autenticación
PermitRootLogin no              # NUNCA permitir root directamente
PasswordAuthentication no       # solo claves SSH
PubkeyAuthentication yes        # habilitar autenticación por clave
AuthorizedKeysFile .ssh/authorized_keys
PermitEmptyPasswords no         # no permitir contraseñas vacías
MaxAuthTries 3                  # máximo 3 intentos antes de cortar
LoginGraceTime 20               # 20 segundos para autenticarse

# Usuarios permitidos (whitelist)
AllowUsers anghelo deploy       # solo estos usuarios
# AllowGroups ssh_users         # alternativa: por grupo

# Sesión
ClientAliveInterval 300         # keepalive cada 5 minutos
ClientAliveCountMax 2           # 2 timeouts = desconectar
MaxSessions 10                  # máximo 10 sesiones simultáneas

# Seguridad adicional
X11Forwarding no                # deshabilitar reenvío X11
AllowTcpForwarding no           # deshabilitar túneles (si no los necesitas)
Banner /etc/issue.net           # mostrar banner de advertencia
PrintLastLog yes                # mostrar último login

# Criptografía (buenos valores por defecto en SSH moderno)
# Si quieres ser explícito:
# Ciphers aes256-gcm@openssh.com,chacha20-poly1305@openssh.com
# MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com
# KexAlgorithms curve25519-sha256,diffie-hellman-group16-sha512

DESPUÉS DE CAMBIAR LA CONFIG:
  sudo sshd -t              → verificar sintaxis ANTES de reiniciar
  sudo systemctl reload sshd  → recargar sin desconectar sesiones activas
  # NO hacer restart si estás conectado por SSH — podrías quedarte afuera
EOF
echo ""

# -----------------------------------------------------------------------------
# VERIFICAR CONFIG ACTUAL
# -----------------------------------------------------------------------------
echo "=== Análisis de la config actual ==="
if [[ -f /etc/ssh/sshd_config ]]; then
    VERDE="\033[32m"; ROJO="\033[31m"; AMARILLO="\033[33m"; RESET="\033[0m"

    check() {
        local param="$1" expected="$2" actual
        actual=$(grep "^$param" /etc/ssh/sshd_config 2>/dev/null | awk '{print $2}')
        if [[ "$actual" == "$expected" ]]; then
            echo -e "  ${VERDE}[OK]${RESET}   $param $actual"
        elif [[ -z "$actual" ]]; then
            echo -e "  ${AMARILLO}[SKIP]${RESET} $param no configurado (default del sistema)"
        else
            echo -e "  ${ROJO}[WARN]${RESET} $param $actual (recomendado: $expected)"
        fi
    }

    check "PermitRootLogin"       "no"
    check "PasswordAuthentication" "no"
    check "PermitEmptyPasswords"  "no"
    check "X11Forwarding"         "no"
    check "MaxAuthTries"          "3"
    check "Protocol"              "2"
fi
echo ""

echo "=== Versión de SSH ==="
ssh -V 2>&1
