#!/usr/bin/env bash
# =============================================================================
# 02_solucion.sh
# Solución — Ejercicio 2
# =============================================================================

VPS="vps"  # alias de ~/.ssh/config

echo "=== 1. TÚNEL LOCAL ==="
echo ""
echo "Levantar servidor HTTP en el VPS (puerto 9999):"
echo "  ssh $VPS 'nohup python3 -m http.server 9999 > /tmp/http.log 2>&1 &'"
ssh "$VPS" 'nohup python3 -m http.server 9999 > /tmp/http.log 2>&1 &' 2>/dev/null && \
    echo "  Servidor iniciado." || echo "  (VPS no disponible en este momento)"
echo ""

echo "Crear túnel local (localhost:8888 → vps:9999):"
echo "  ssh -fN -L 8888:localhost:9999 $VPS"
ssh -fN -L 8888:localhost:9999 "$VPS" 2>/dev/null && echo "  Túnel creado." || \
    echo "  (VPS no disponible)"
sleep 1

echo "Verificar túnel:"
ss -tlnp 2>/dev/null | grep 8888 || echo "  (túnel no activo)"

echo "Acceder al servicio:"
curl -s --max-time 3 http://localhost:8888 2>/dev/null | head -3 || \
    echo "  (sin respuesta)"

echo "Matar túnel:"
pkill -f "ssh -fN -L 8888" 2>/dev/null && echo "  Túnel eliminado." || true
echo ""

echo "=== 2. SOCKS PROXY ==="
echo ""
echo "  Comando: ssh -fN -D 1080 $VPS"
echo "  Verificar: ss -tlnp | grep 1080"
echo "  Prueba: curl --socks5 localhost:1080 https://api.ipify.org"
echo "  (mostraría la IP del VPS, no la tuya)"
echo ""

echo "=== 3. COMANDOS REMOTOS ==="
echo ""
for cmd in "uname -a" "uptime" "df -h /"; do
    echo "  ssh $VPS '$cmd':"
    ssh -o ConnectTimeout=5 "$VPS" "$cmd" 2>/dev/null | awk '{print "    "$0}' || \
        echo "    (VPS no disponible)"
    echo ""
done

echo "=== 4. RSYNC ==="
echo ""
echo "  Sincronizar ~/proyectos/ al VPS:"
echo "  rsync -avz ~/proyectos/ $VPS:~/backup_proyectos/"
echo ""
echo "  Con --delete (elimina en remoto lo que no está en local):"
echo "  rsync -avz --delete ~/proyectos/ $VPS:~/backup_proyectos/"
echo ""
echo "  Ver qué cambiaría (dry-run):"
echo "  rsync -avzn ~/proyectos/ $VPS:~/backup_proyectos/"
