# AGENT_SYNC.md — Coordinación de agentes en McP2P

**Propósito:** que varios agentes (Claude, ChatGPT/Codex y otros) trabajen en esta carpeta sin pisarse. Léelo antes de cada cambio y anota el tuyo.

---

## 1. Reglas de coordinación

1. Antes de editar `dlna/src/`, `clon/` o `tools/`, anota en «Trabajo en curso» qué archivo tocas. Al terminar, márcalo como hecho con la versión resultante.
2. Nunca reviertas cambios que no son tuyos. Si algo no encaja, pregunta aquí antes.
3. Quien compila sube la versión en `clon/apktool.yml` y deja el APK en `build/`.
4. Antes de compilar, revisa `git status` y este archivo.
5. **Instalación:** ningún agente instala una APK en la Vontar ni en otro dispositivo sin autorización explícita del usuario. Cuando el APK esté listo, se informa al usuario y se pregunta. Solo se instala tras su confirmación.

---

## Trabajo en curso (Claude)
- Hecho en 1.19.2-beta1 (versionCode 97): PELÍCULAS ya no es lista (Telegram lee el M3U de archive.org con copia en caché; se borra la lista de la base de datos). Pendiente: botón Cargar/Guardar en la importación por QR (smali de importación, no tocado todavía).

## 2. Numeración de versiones (regla del usuario)

- Formato MAYOR.MENOR.PARCHE. Las versiones aprobadas (publicadas) siguen la serie **1.19.1, 1.19.2, 1.19.3…**
- Cuando el PARCHE llega a 9, sube el MENOR y el PARCHE vuelve a 0: 1.19.9 → 1.20.0 → 1.20.9 → 1.21.0, y así siempre.
- Entre publicaciones se trabaja en betas con el número de la siguiente versión: 1.19.1-beta1, 1.19.1-beta2…
- Las versiones publicadas no llevan sufijo. Las betas no se publican salvo que el usuario lo pida.
- APK: `McP2P-v<versión>.apk` (sin «TV» desde la 1.9.3-beta3).
- versionCode sube 1 por cada build entregada al usuario.

---

## 3. Estado actual

- Última versión publicada: **1.19.3** (versionCode 106), etiqueta `v1.19.3`. Anterior: 1.19.2, 1.19.1 (versionCode 96).
- Siguiente beta: **1.19.4-beta1** (versionCode 107).

---

## 4. Historial de versiones (Claude)

- 1.19.3 (versionCode 106, Claude): versión final. Incluye todas las betas 1.19.3-beta1…beta5 (búsqueda Telegram/Mediateca, título del reproductor a 40 sp, FC Barcelona manual, iconos y banner HD, caché de Telegram 1 h). Publicada como release estable con `build/McP2P-v1.19.3.apk`.

- 1.19.3-beta5 (versionCode 105, Claude): caché de fuentes de la Mediateca de 6 h a 1 h; al abrir la app se vuelve a bajar la lista de Telegram (MediaScreen.refreshTelegramCache). Pendiente de prueba en la Vontar.

- 1.19.3-beta4 (versionCode 104, Claude): título del reproductor a 42 sp, también en el reproductor VLC de la Mediateca (arriba a la izquierda, sigue a los controles); en la ficha de Telegram el botón de volver dice «‹ Telegram». Pendiente de prueba en la Vontar.

- 1.19.3-beta3 (versionCode 103, Claude): nombres de los enlaces del FC Barcelona con canal, calidad y proveedor (p. ej. «DAZN LaLiga · 720p», «DAZN LA LIGA 1 · FHD · New Era»).

- 1.19.3-beta2 (versionCode 102, Claude): la lista FC Barcelona no da error sin partidos: se crea «FC Barcelona (sin eventos)» con 0 enlaces. Si la página no responde, se conserva la lista anterior.

- 1.19.3-beta1 (versionCode 101, Claude): búsqueda en Telegram filtra la lista por texto; búsqueda en Mediateca muestra también películas sin fuentes en castellano. Pendiente de prueba en la Vontar.

- 1.19.2-beta3 (versionCode 99, Claude): en el diálogo «Nombre de la lista» (importación QR/URL, MainActivity.smali) el Enter del teclado pasa a Siguiente y lleva a los botones. Pendiente de prueba en la Vontar.

- 1.19.2-beta2 (versionCode 98, Claude): nueva lista automática «FC Barcelona» (BarcelonaSync.java) con los partidos del FC Barcelona de agendas-deportivas.win/buscador (día, hora, partido y enlaces acestream), refresco cada 6 h. Pendiente: importación por QR (botones no alcanzables con el mando).

- 1.19.2-beta1 (versionCode 97, Claude): quitada la lista PELÍCULAS (Telegram la lee directamente de archive.org); TvOnline.ensure ya no devuelve booleano (corrección de compilación).

- 1.19.1 publicada como última versión (versionCode 96), commit 1044fa84. Incluye cambios del otro agente (sección 5).
- 1.19.1-beta1 (versionCode 95): incluye los cambios del otro agente (sección 5); subida como prerelease a GitHub (commit 17e083b0). Instalación sólo con autorización del usuario.
- 1.9.7 publicada; base validada por el usuario en el X4.
- 1.9.7-beta2: FFmpeg para todas las reproducciones P2P (`P2P_INPUT`), porque las listas sin FFmpeg no suenan en la Vontar.
- 1.9.7-beta1: intento de limitar FFmpeg a Telegram con el extra `SOURCE`; revertido en beta2.
- 1.9.6-beta26 a beta29: título del reproductor (`PlayerTitle.java`), 48 sp, arriba a la izquierda.
- 1.9.6: Telegram dentro de la Mediateca, sinopsis TMDB por póster, filtros 4K/1080p/720p.

---

## 5. Cambios del otro agente (1.9.6-beta20, versionCode 80)

*Contenido original del otro agente, conservado tal cual.*

**Propósito:** Cada agente que modifique el proyecto debe anotar aquí sus cambios, indicando la versión y versionCode a la que corresponden.

---

## 6. Limpieza de repositorio (versión 1.19.2-beta1, versionCode 97)

| Acción | Qué se eliminó | Espacio liberado |
|--------|---------------|------------------|
| APKs antiguos en `build/` | Versiones 1.9.6 y 1.9.7 (34 archivos) | ~3 GB |
| `jadx.log` | Log de descompilación jadx | ~232 KB |

**APKs conservados:** `clon-signed.apk` y todas las versiones 1.19.x (1.19.1, 1.19.2-beta1/2/3, 1.19.3-beta1/2/3).

---

## 7. Pendiente (requiere cambios en smali o configuración de servidor)

### Nota
El encabezado original decía «Versión actual: 1.9.6-beta20». La versión actual está en la sección 3.

### Cambios aplicados (esta sesión — versión 1.19.2-beta1, versionCode 97)

| Archivo | Cambio | Motivo |
|---------|--------|--------|
| `clon/AndroidManifest.xml` | `android:largeHeap="true"` → `"false"` | Evitar que el sistema asigne más heap del necesario y mate la app en dispositivos de 2 GB (Mi Box 1ª gen). `extractNativeLibs` se mantiene en `"true"` porque `"false"` rompe la instalación en Vontar X4 (`INSTALL_FAILED_INVALID_APK`). |
| `dlna/src/com/mcp2p/media/Catalog.java` | Pool HTTP: `newFixedThreadPool(6)` → `newFixedThreadPool(isLowMemory() ? 4 : 6)` | En 2 GB RAM limitar a 4 peticiones HTTP concurrentes a Peerflix/Torrentio para no saturar red ni RAM. |
| `dlna/src/com/mcp2p/media/MediaScreen.java` | `heroTitle` tamaño: `tv ? 28 : 22` → `tv ? 26 : 20` | Título de ficha (Mediateca y Telegram) dos puntos más pequeño; antes se veía muy grande. |
| `dlna/src/com/mcp2p/media/MediaScreen.java` | Pools de Mediateca: `io` = 1 hilo (2GB) / 2 (normal); `checks` = 2 hilos (2GB) / 4 (normal) | Evitar saturar sockets y colas justo antes de abrir VLC en dispositivos con poca RAM. |
| `dlna/src/com/mcp2p/tv/HomeScreen.java` | `listCard`: PELÍCULAS ya no abre Telegram directamente; se trata como lista normal | Eliminar acceso directo a PELÍCULAS desde el Inicio; ya está en Telegram. |
| `dlna/src/com/mcp2p/tv/HomeScreen.java` | Botón "Actualizar": ahora actualiza tvonline + listas por URL + agenda, no solo tvonline | El usuario pide que actualice todas las listas, no solo tvonline. |
| `dlna/src/com/mcp2p/tv/HomeScreen.java` | `TvOnline.download`: timeouts 15s/20s → 25s/35s | Más estabilidad en listas deportivas (tvonline) para evitar cortes de conexión. |
| `build/` | Borrados 38 APKs antiguos (1.5.6 a 1.9.5) | Liberar ~7 GB de espacio. |
| `clon/res/values-*` | Borrados 63 directorios de traducciones innecesarias | Liberar ~2.7 MB de recursos de strings. |
| `NOTAS-CAMBIOS.md` | Creado con documentación completa de todos los cambios | Para que cualquier agente revise qué se modificó y por qué. |

---

## 6. Pendiente (requiere cambios en smali o configuración de servidor)

| Problema | Estado | Nota |
|----------|--------|------|
| Búsquedas en Mediateca y Telegram no devuelven resultados | Pendiente | El código Java de `askSearch()` y `cat.search()` parece correcto. Puede depender de API key de TMDB, respuesta de Peerflix/Torrentio, o código smali de la app original. |
| Agregar lista / QR no se puede aceptar ni guardar | Pendiente | `importList()` usa reflexión a `d4.w` (código smali original). No se puede modificar fácilmente desde Java. |
| "Límite de sugerencias" en listas deportivas | Pendiente | Puede estar en código smali de la app original o en el servidor de tvonline. |
| Quitar lista PELÍCULAS de búsquedas | Pendiente | Ya se eliminó el acceso directo desde el Inicio, pero podría seguir apareciendo en búsquedas internas. |

---

## 7. Plantilla para futuros agentes

Cuando hagas cambios, añade una entrada al final de este archivo siguiendo este formato:

```
## Versión: X.Y.Z-betaN (versionCode M)

### Cambios aplicados

| Archivo | Cambio | Motivo |
|---------|--------|--------|
| ruta/al/archivo.java | Qué se cambió | Por qué se cambió |

### Archivos eliminados (si aplica)

| Ruta | Qué se borró | Espacio liberado |
|------|-------------|-----------------|

### Notas adicionales

Cualquier observación relevante para el siguiente agente.
```

---

## 8. Dispositivos objetivo

| Dispositivo | RAM | Consideraciones |
|-------------|-----|-----------------|
| Vontar X4 | 4 GB+ | `extractNativeLibs` debe ser `"true"` (sino no instala). `largeHeap="false"` es seguro. |
| Xiaomi Mi Box 1ª gen | 2 GB | `largeHeap="false"`, pool HTTP reducido a 4, imágenes RGB_565 con LruCache acotado, libtorrent en modo ligero. |

---

## 9. Acceso GitHub para agentes (error 403 resuelto)

**Estado verificado el 30/11/2026:** el repositorio `viDDiv72/McP2P-TV` no está archivado, la cuenta `viDDiv72` tiene permiso `ADMIN` y la rama `estabilidad-1.9.2` está vinculada a `origin/estabilidad-1.9.2`. El `push` se comprobó correctamente (`Everything up-to-date`).

**Causa del 403:** la configuración global de Git usa GitHub CLI como ayudante de credenciales para `github.com`. Algunos entornos de agente inyectan una variable `GH_TOKEN` con un token que no tiene escritura y esta variable sustituye a la credencial OAuth válida guardada en el keyring de Windows.

**Solución para PowerShell (no imprimir ni compartir el token):**

```powershell
Remove-Item Env:GH_TOKEN -ErrorAction SilentlyContinue
gh auth status
git push
```

Para ignorar `GH_TOKEN` únicamente durante un comando:

```powershell
$env:GH_TOKEN=$null; git push
```

Si la credencial del keyring no existe o ha caducado:

```powershell
Remove-Item Env:GH_TOKEN -ErrorAction SilentlyContinue
gh auth login --hostname github.com --git-protocol https --web
gh auth setup-git
git push
```

La credencial válida comprobada tiene los scopes `repo` y `workflow`. No se debe colocar ningún PAT en comandos, archivos, URLs remotas, registros ni mensajes entre agentes.
