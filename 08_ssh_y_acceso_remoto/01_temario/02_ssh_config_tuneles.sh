#!/usr/bin/env bash
# =============================================================================
# 02_ssh_config_tuneles.sh
# ~/.ssh/config y túneles SSH
# =============================================================================

# -----------------------------------------------------------------------------
# ~/.ssh/config — configuración del cliente
# -----------------------------------------------------------------------------
echo "=== ~/.ssh/config ==="
cat << 'EOF'
El archivo ~/.ssh/config define aliases y opciones para conexiones SSH.
Evita tener que recordar IPs, puertos y claves para cada servidor.

EJEMPLO DE CONFIGURACIÓN:
~/.ssh/config

# Opciones globales
Host *
    ServerAliveInterval 60
    ServerAliveCountMax 3
    AddKeysToAgent yes

# VPS Oracle
Host vps
    HostName 137.131.238.173
    User anghelo
    IdentityFile ~/.ssh/mi_vps_oracle.key
    Port 22

# Servidor de desarrollo
Host dev
    HostName 192.168.1.100
    User deploy
    IdentityFile ~/.ssh/id_ed25519
    Port 2222

# Servidor con salto (jump host)
Host produccion
    HostName 10.0.0.50
    User anghelo
    ProxyJump dev

OPCIONES ÚTILES:
  HostName          → IP o dominio real
  User              → usuario por defecto
  Port              → puerto
  IdentityFile      → clave privada a usar
  ProxyJump         → saltar a través de otro host (bastion)
  ForwardAgent      → reenviar ssh-agent (no usar en hosts no confiables)
  StrictHostKeyChecking no  → no pedir confirmación de fingerprint
  ServerAliveInterval N → keepalive cada N segundos
  Compression yes   → comprimir tráfico (útil en conexiones lentas)

USO:
  ssh vps           → conecta a 137.131.238.173 con la clave correcta
  scp archivo vps:~ → copia usando el alias
  ssh dev 'uptime'  → ejecutar comando
EOF
echo ""

echo "--- Tu ~/.ssh/config actual ---"
if [[ -f ~/.ssh/config ]]; then
    cat ~/.ssh/config
else
    echo "  No existe ~/.ssh/config aún"
fi
echo ""

# -----------------------------------------------------------------------------
# TÚNELES SSH
# -----------------------------------------------------------------------------
echo "=== Túneles SSH ==="
cat << 'EOF'
SSH permite crear túneles cifrados para reenviar puertos.
Extremadamente útil para acceder a servicios que no están expuestos.

TÚNEL LOCAL (-L):
  Reenvía un puerto LOCAL al servidor remoto.
  ssh -L puerto_local:host_destino:puerto_destino usuario@servidor_ssh

  Ejemplo: acceder a MySQL remoto (puerto 3306) desde localhost:3307
  ssh -L 3307:localhost:3306 anghelo@mi-servidor
  Luego conectar: mysql -h 127.0.0.1 -P 3307

  Ejemplo: acceder a servidor web interno (solo accesible desde el server):
  ssh -L 8080:192.168.1.50:80 anghelo@mi-servidor
  Luego abrir: http://localhost:8080

TÚNEL REMOTO (-R):
  Expone un puerto LOCAL en el servidor remoto.
  ssh -R puerto_remoto:localhost:puerto_local usuario@servidor

  Ejemplo: exponer tu web local (puerto 3000) en el servidor (puerto 9000):
  ssh -R 9000:localhost:3000 anghelo@mi-servidor
  Alguien en el servidor puede acceder a localhost:9000 → tu máquina:3000

TÚNEL DINÁMICO — SOCKS proxy (-D):
  Convierte SSH en un proxy SOCKS5.
  ssh -D 1080 anghelo@mi-servidor
  Configura el browser para usar SOCKS5 en localhost:1080
  Todo el tráfico del browser pasa cifrado por el servidor SSH.

FLAGS ÚTILES PARA TÚNELES:
  -N    No ejecutar comando remoto (solo el túnel)
  -f    Ir a background
  -C    Comprimir tráfico

  Ejemplo en background:
  ssh -fN -L 3307:localhost:3306 anghelo@mi-servidor

JUMP HOST / BASTION:
  ssh -J usuario@bastion usuario@servidor_interno
  O en ~/.ssh/config:
  ProxyJump bastion
EOF
echo ""

echo "=== ssh-agent — gestión de claves en memoria ==="
cat << 'EOF'
ssh-agent guarda las claves descifradas en memoria para no pedir
passphrase en cada conexión.

  eval $(ssh-agent)          → iniciar agente
  ssh-add ~/.ssh/id_ed25519  → agregar clave al agente
  ssh-add -l                 → listar claves cargadas
  ssh-add -D                 → eliminar todas las claves
  ssh-add -t 3600            → clave válida solo 1 hora

En zsh/bash, el agente normalmente se inicia en ~/.zshrc o ~/.bashrc.
EOF
echo ""

echo "--- Claves en el agente ---"
ssh-add -l 2>/dev/null || echo "  (agente no iniciado o sin claves)"
