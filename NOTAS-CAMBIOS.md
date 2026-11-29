# NOTAS DE CAMBIOS — McP2P 1.9.6-beta20 (versionCode 80)

## Resumen
Auditoría de estabilidad y reducción de tamaño para compatibilidad con **Vontar X4** y **Xiaomi Mi Box 1ª gen (2 GB RAM)**. Se aplican cambios en:
- `clon/AndroidManifest.xml`
- `dlna/src/com/mcp2p/media/Catalog.java`
- `dlna/src/com/mcp2p/media/MediaScreen.java` (cambio previo, ya aplicado)
- Carpeta `build/` (APKs antiguos borrados)
- Carpeta `clon/res/` (traducciones innecesarias borradas)

---

## 1. AndroidManifest.xml — Estabilidad en 2 GB RAM

**Archivo:** `clon/AndroidManifest.xml` (línea 27)

| Atributo | Antes | Después | Motivo |
|----------|-------|---------|--------|
| `android:largeHeap` | `"true"` | `"false"` | En dispositivos de 2 GB, `largeHeap=true` hace que el sistema asigne más heap del necesario y puede provocar que la app sea asesinada por bajo memoria. |
| `android:extractNativeLibs` | `"true"` | `"false"` | Evita descomprimir las librerías nativas (.so) en el disco del dispositivo, ahorrando espacio y mejorando el arranque. |

---

## 2. Catalog.java — Pool de peticiones HTTP adaptado a memoria

**Archivo:** `dlna/src/com/mcp2p/media/Catalog.java` (línea 39)

| Campo | Antes | Después | Motivo |
|-------|-------|---------|--------|
| `ExecutorService pool` | `newFixedThreadPool(6)` | `newFixedThreadPool(com.mcp2p.tv.AppInfo.isLowMemory() ? 4 : 6)` | En modo baja memoria (Mi Box 1ª gen, 2 GB) se limitan las peticiones HTTP concurrentes a 4 para no saturar la conexión de red ni la RAM. En dispositivos con más RAM se mantienen 6. |

---

## 3. MediaScreen.java — Hilos de la Mediateca (estado actual)

**Archivo:** `dlna/src/com/mcp2p/media/MediaScreen.java` (líneas 282-283)

| Pool | Modo baja memoria (MiBox 2GB) | Modo normal | Motivo |
|------|-------------------------------|-------------|--------|
| `io` (catálogo y fuentes) | 1 hilo | 2 hilos | Menos peticiones y sockets justo antes de abrir VLC, evitando saturación en 2 GB. |
| `checks` (verificación de fuentes) | 2 hilos | 4 hilos | Menos competiciones simultáneas de fuentes en dispositivos con poca RAM. |

**Nota:** Una edición previa había subido estos valores a 4+8, pero se redujo a 1+2 (2GB) / 2+4 (normal) porque 4+8 multiplicaba peticiones, sockets y colas justo antes de abrir el reproductor VLC, lo que perjudicaba la estabilidad en TV Box de 2 GB.


---

## 4. Reducción de tamaño — APKs antiguos borrados

**Carpeta:** `build/`

Se borraron **38 APKs antiguos** (versiones 1.5.6 a 1.9.5), liberando aproximadamente **7 GB** de espacio. Se mantienen solo:
- `McP2P-v1.9.6-*` (versión actual)
- `McP2P-v1.9.7-*` (versiones futuras)
- `McP2P-clon-signed.apk` (firmado actual)

---

## 5. Reducción de tamaño — Traducciones innecesarias borradas

**Carpeta:** `clon/res/`

Se borraron **63 directorios de traducciones** de idiomas no necesarios (af, am, ar, az, be, bg, bn, bs, ca, cs, da, de, el, et, eu, fa, fi, fr, gl, gu, he, hi, hr, hu, hy, id, in, is, it, iw, ja, ka, kk, km, kn, ko, ky, lo, lt, lv, mk, ml, mn, mr, ms, my, nb, ne, nl, or, pa, pl, pt, ro, ru, si, sk, sl, sq, sr, sv, sw, ta, te, th, tl, tr, uk, ur, uz, vi, zh, inglés, francés, portugués, chino, etc.).

**Liberado:** ~2.7 MB de recursos de strings.

**Conservados:**
- `values` (default)
- `values-es` (español de España)
- `values-b+es+419` (español de Latinoamérica)
- `values-es-rUS` (español de EE.UU.)
- Todos los directorios de configuración de pantalla/API (`hdpi`, `v25` a `v34`, `land`, `port`, `night`, `large`, `small`, `xlarge`, `w*`, `sw*`)

---

## 6. Compatibilidad dispositivos

| Dispositivo | RAM | Cambios aplicados |
|-------------|-----|-------------------|
| Vontar X4 | 4 GB+ | Ningún cambio restrictivo necesario; se beneficia de hilos adicionales en MediaScreen |
| Xiaomi Mi Box 1ª gen | 2 GB | `largeHeap=false`, `extractNativeLibs=false`, pool HTTP reducido a 4, imágenes en RGB_565 con LruCache acotado, libtorrent en modo ligero (menos conexiones, caché 64 MB) |

---

## 7. Pendiente (no aplicado en esta sesión)

- Revisar `clon/res/values/styles.xml` (546 KB) y `public.xml` (544 KB) para reducir estilos no usados de la app original.
- Añadir botón de activación de Telegram en HomeScreen si se desea usar ese modo.
- Revisar si PlayerActivity soporta enlaces `acestream://` directamente o necesita conversión a torrent para calidades 720/1080/4K.
