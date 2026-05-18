#!/usr/bin/env bash
# =============================================================================
# 01_ssh_basico.sh
# SSH — Secure Shell, conexiones remotas seguras
# =============================================================================

# -----------------------------------------------------------------------------
# ¿QUÉ ES SSH?
# -----------------------------------------------------------------------------
echo "=== SSH ==="
cat << 'EOF'
SSH (Secure Shell) es el protocolo estándar para acceder a sistemas
remotos de forma segura. Todo el tráfico va cifrado.

Reemplaza a: telnet, rsh, rcp (todos sin cifrado)
Puerto por defecto: 22
Protocolo: SSHv2 (SSHv1 obsoleto e inseguro)

COMPONENTES:
  sshd     → servidor SSH (corre en el servidor)
  ssh      → cliente SSH (lo que usas tú)
  scp      → copia segura de archivos
  sftp     → FTP sobre SSH
  ssh-keygen  → generación de claves
  ssh-copy-id → instalar clave pública en servidor
  ssh-agent   → agente de claves en memoria
EOF
echo ""

# -----------------------------------------------------------------------------
# CONEXIÓN BÁSICA
# -----------------------------------------------------------------------------
echo "=== Comandos de conexión ==="
cat << 'EOF'
CONECTAR:
  ssh usuario@host
  ssh usuario@192.168.1.100
  ssh -p 2222 usuario@host        → puerto no estándar
  ssh -i ~/.ssh/mi_clave usuario@host  → clave específica

EJECUTAR COMANDO REMOTO (sin shell interactiva):
  ssh usuario@host 'ls -la /var/www'
  ssh usuario@host 'df -h'
  ssh usuario@host 'sudo systemctl status nginx'

COPIAR ARCHIVOS:
  scp archivo.txt usuario@host:/destino/
  scp usuario@host:/remoto/archivo.txt ./local/
  scp -r carpeta/ usuario@host:/destino/   → recursivo
  scp -P 2222 archivo.txt usuario@host:/  → puerto no estándar

SFTP (transferencia interactiva):
  sftp usuario@host
  > ls, get archivo, put archivo, cd, lcd, exit

MONTAR FILESYSTEM REMOTO:
  sshfs usuario@host:/ruta /mnt/local
  fusermount -u /mnt/local   → desmontar
EOF
echo ""

# -----------------------------------------------------------------------------
# AUTENTICACIÓN POR CLAVE — lo correcto
# -----------------------------------------------------------------------------
echo "=== Autenticación por clave SSH ==="
cat << 'EOF'
La autenticación por contraseña es vulnerable a fuerza bruta.
Las claves SSH son el estándar seguro.

CÓMO FUNCIONA:
  1. Generas un par de claves: PRIVADA (tú) + PÚBLICA (servidor)
  2. La pública va en ~/.ssh/authorized_keys del servidor
  3. Al conectarte, el servidor te pide probar que tienes la privada
     (sin revelarla — mediante criptografía asimétrica)

GENERAR CLAVE:
  ssh-keygen -t ed25519 -C "anghelo@mi-pc"   → Ed25519 (recomendado)
  ssh-keygen -t rsa -b 4096 -C "anghelo"     → RSA 4096 (compatible)

  Archivos generados:
  ~/.ssh/id_ed25519      → clave PRIVADA (NUNCA compartir)
  ~/.ssh/id_ed25519.pub  → clave PÚBLICA (va al servidor)

INSTALAR CLAVE EN SERVIDOR:
  ssh-copy-id usuario@host              → automático
  ssh-copy-id -i ~/.ssh/id_ed25519.pub usuario@host

  Manual:
  cat ~/.ssh/id_ed25519.pub | ssh usuario@host \
      'mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys'

PERMISOS CRÍTICOS:
  chmod 700 ~/.ssh
  chmod 600 ~/.ssh/id_ed25519          → clave privada
  chmod 644 ~/.ssh/id_ed25519.pub      → clave pública
  chmod 600 ~/.ssh/authorized_keys
EOF
echo ""

echo "=== Claves SSH existentes ==="
ls -la ~/.ssh/ 2>/dev/null || echo "  ~/.ssh/ no existe aún"
