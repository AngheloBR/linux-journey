#!/usr/bin/env bash
# =============================================================================
# 02_ejercicio.sh
# Ejercicio 2 — DNS en profundidad
# =============================================================================

# INSTRUCCIONES:
# Usa dig para responder cada pregunta:
#
# 1. ¿Cuál es la IP de github.com? ¿Y su IPv6?
#    dig github.com A +short
#    dig github.com AAAA +short
#
# 2. ¿Quiénes son los nameservers de google.com?
#    dig google.com NS +short
#
# 3. ¿Cuáles son los servidores de correo de gmail.com?
#    dig gmail.com MX +short
#    ¿Qué significa el número antes del servidor?
#
# 4. ¿Cuál es el PTR (reverse DNS) de 1.1.1.1?
#    dig -x 1.1.1.1 +short
#
# 5. Consulta github.com usando el DNS de Cloudflare (1.1.1.1):
#    dig @1.1.1.1 github.com +short
#    Y usando el de Google (8.8.8.8):
#    dig @8.8.8.8 github.com +short
#    ¿Hay diferencia en los resultados?
#
# 6. ¿Cuál es el TTL del registro A de google.com?
#    dig google.com A | grep "IN A"
#    ¿Qué significa ese número?
#
# 7. Agrega esta línea a /etc/hosts (requiere sudo):
#    127.0.0.1 mi-servidor-local.test
#    Luego verifica con: ping -c 1 mi-servidor-local.test
#    Luego elimina la línea.
#    (pista: sudo sed -i '/mi-servidor-local/d' /etc/hosts)
#
# Escribe tu solución debajo:
# -----------------------------------------------------------------------------
