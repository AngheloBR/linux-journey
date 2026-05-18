# 🔍 Proyecto Final — SysAudit

> Script de auditoría completa del sistema Linux.  
> Pon en práctica todo lo aprendido en el curso en un solo script de producción.

---

## ¿Qué vas a construir?

**SysAudit** — un script bash que audita el estado de seguridad y salud de un sistema Linux. Genera un reporte completo con un score de seguridad y detecta anomalías en permisos, usuarios, servicios, red y logs.

---

## Requisitos técnicos

El script debe llamarse `sysaudit.sh` y aceptar estos flags:

```
./sysaudit.sh [opciones]

MÓDULOS:
  -u   Auditar usuarios y permisos
  -s   Auditar servicios y procesos
  -n   Auditar red y puertos
  -f   Auditar firewall (UFW/iptables)
  -l   Analizar logs en busca de anomalías
  -a   Ejecutar todos los módulos (default sin flags)

OPCIONES:
  -o <archivo>   Guardar reporte en archivo
  -v             Verbose
  -h             Ayuda
```

---

## Módulos a implementar

### `-u` Usuarios y permisos
- Usuarios con shell válida (no /nologin)
- Usuarios con UID 0 distintos de root
- Usuarios sin contraseña (`/etc/shadow`)
- Permisos de `/etc/passwd`, `/etc/shadow`, `/etc/sudoers`
- Archivos SUID en el sistema (máximo profundidad 4)
- Archivos SGID en el sistema
- Archivos world-writable fuera de `/tmp`
- Archivos sin dueño (orphaned)

### `-s` Servicios y procesos
- Servicios habilitados al arranque (listar y contar)
- Servicios fallidos
- Top 5 procesos por CPU y memoria
- Procesos zombie
- Uptime y carga del sistema

### `-n` Red y puertos
- Interfaces de red con estado
- Puertos TCP/UDP en escucha (ss -tlnp)
- Puertos escuchando en 0.0.0.0 (expuestos externamente)
- Conectividad a internet (ping 8.8.8.8)
- DNS funcionando (resolver google.com)

### `-f` Firewall
- Estado de UFW (activo/inactivo)
- Reglas activas
- Configuración SSH: PermitRootLogin, PasswordAuthentication, MaxAuthTries
- Estado de fail2ban (si está instalado)

### `-l` Logs y anomalías
- Errores en journal de las últimas 24h (conteo)
- Intentos de login fallidos
- Uso de sudo reciente
- Últimos reinicios
- Archivos de log más grandes en `/var/log`

---

## Sistema de scoring

Cada verificación suma o resta puntos:

| Verificación | Puntos |
|-------------|--------|
| Solo root con UID 0 | +5 |
| No hay usuarios sin contraseña | +5 |
| /etc/shadow permisos correctos | +5 |
| No hay archivos world-writable | +10 |
| No hay servicios fallidos | +5 |
| Menos de 20 servicios habilitados | +5 |
| UFW activo | +10 |
| PermitRootLogin no | +10 |
| PasswordAuthentication no | +10 |
| tcp_syncookies activado | +5 |
| randomize_va_space = 2 | +5 |
| No hay procesos zombie | +5 |
| DNS funcionando | +5 |
| Internet accesible | +5 |
| fail2ban activo | +10 |

**Total posible: 100 puntos**

Rating:
- `< 40` → 🔴 CRÍTICO
- `40-60` → 🟠 INSEGURO
- `60-80` → 🟡 MEJORABLE
- `80-90` → 🟢 BUENO
- `> 90`  → 🔵 EXCELENTE

---

## Estructura sugerida

```bash
#!/usr/bin/env bash
set -euo pipefail

# === CONFIGURACIÓN ===
# constantes, colores, score, flags

# === UTILIDADES ===
# log(), die(), sep(), header(), pass(), fail(), warn()
# trap EXIT

# === MÓDULO USUARIOS ===
# auditar_usuarios()

# === MÓDULO SERVICIOS ===
# auditar_servicios()

# === MÓDULO RED ===
# auditar_red()

# === MÓDULO FIREWALL ===
# auditar_firewall()

# === MÓDULO LOGS ===
# auditar_logs()

# === REPORTE FINAL ===
# generar_reporte()

# === PARSEO DE FLAGS ===
# getopts

# === MAIN ===
```

---

## Conceptos del curso aplicados

| Módulo | Aplicado en |
|--------|-------------|
| 01 Filesystem | find con -perm, -nouser, rutas |
| 02 Permisos | stat, chmod, SUID/SGID/sticky |
| 03 Procesos | ps, pgrep, systemctl |
| 04 Redes | ss, ip, ping, dig |
| 05 Almacenamiento | df, du |
| 06 Logs | journalctl, /var/log |
| 07 Seguridad | SUID, world-writable, /etc/shadow |
| 08 SSH | sshd_config, claves |
| 09 Firewall | ufw, iptables, fail2ban |
| 10 Administración | sysctl, servicios, paquetes |

---

## Criterios de evaluación

- [ ] Corre sin errores con cada flag por separado
- [ ] Corre completo con `-a` o sin flags
- [ ] El score se calcula correctamente
- [ ] La salida tiene colores, separadores y es legible
- [ ] Con `-o` guarda el reporte en archivo
- [ ] `set -euo pipefail` activado
- [ ] `trap EXIT` para limpieza
- [ ] Funciones separadas por módulo
- [ ] `getopts` para los flags

---

## Solución de referencia

Si te atascas consulta [`solucion/sysaudit.sh`](solucion/sysaudit.sh).  
Intenta construirlo por tu cuenta primero.
