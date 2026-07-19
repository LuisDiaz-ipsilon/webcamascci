![Demo de DJ ASCII Cam](demo.gif)

# DJ ASCII Cam

Webcam en vivo → ASCII en tiempo real para proyector, con **detección de persona** y
**reacción a la música**. Pensado para eventos nocturnos con DJ. **Funciona 100% offline.**

## Cómo usarlo (offline, sin internet)

1. **Doble clic en el lanzador de tu sistema:**
   - **macOS:** `start.command`
   - **Windows:** `start.bat`

   Se abre una terminal con las instrucciones. **Déjala abierta** (cerrarla apaga el servidor).
   - macOS, si bloquea el `.command` la primera vez: clic derecho → **Abrir** → **Abrir**.
   - Windows, si aparece "Windows protegió tu PC": **Más información** → **Ejecutar de todas formas**.
2. **Copia la dirección que aparece en la terminal** (`http://localhost:8177/dj-ascii-cam.html`) y **pégala en Chrome**. (No se abre solo, a propósito.)
3. Clic en **▶ Iniciar cámara + mic** y da permiso de **cámara** y **micrófono**.
4. Conecta el proyector como segunda pantalla, arrastra la ventana ahí, tecla **F** = pantalla completa.
5. Tecla **H** = ocultar el panel para que no salga en el proyector.

Para **detener**: cierra la ventana de la terminal.

> ⚠️ Ábrelo **siempre con el lanzador** (`start.command` en Mac, `start.bat` en Windows), no con
> doble clic al HTML. El motor de detección de personas necesita el servidor local (restricción de
> seguridad del navegador). Si abres el HTML directo, la app funciona pero **sin** el efecto de persona.

## Qué hace

- **Fondo**: todo lo que no es persona, en ASCII con símbolos `` .:-=+*#%@`` (chicos).
- **Persona**: detectada con MediaPipe (motor local), dibujada con **letras MAYÚSCULAS más grandes**.
- **Reacción a la música**: el micrófono de la laptop sube el brillo/parpadeo con el volumen.
- **Kick**: en cada golpe grave la persona **se agranda** desde su centro y regresa sola a su tamaño.

## Controles del panel

| Control | Qué hace |
|---|---|
| Resolución fondo | Detalle del ASCII de fondo. |
| Tamaño letra persona | **Menor = letras de la persona más grandes.** |
| Sensibilidad persona | Umbral de detección persona/fondo. |
| Kick — fuerza | Cuánto crece la persona en cada golpe. |
| Kick — sensibilidad | Qué tan fácil dispara el detector (el puntito se pone verde al detectar el golpe). |
| Reacción al audio | Parpadeo general con el volumen. |
| Contraste | Punch de la imagen en oscuridad. |
| Invertir / Espejo | Invierte el fondo / voltea la imagen. |

## Ajuste en el evento (soundcheck)

- Pon música con kick claro y sube **Kick — sensibilidad** hasta que el puntito verde marque cada
  golpe; si marca de más, bájala.
- Ajusta **Kick — fuerza** al gusto (0.35 por defecto; 0.6+ para que brinque mucho).
- El DJ necesita **algo de luz** (una lámpara cálida tenue basta) o la cámara ve negro y no hay ASCII.

## Requisitos

- **macOS:** `python3` o `ruby` (cualquiera; vienen con macOS). El lanzador los detecta solo.
- **Windows:** Python (recomendado); si no lo tienes, el lanzador usa un servidor de PowerShell
  incluido (PowerShell viene con Windows). Si PowerShell falla por permisos, instala Python desde python.org.
- Navegador **Chrome o Edge** recomendado.
- **Copia la carpeta COMPLETA** (incluye `vendor/` con el motor). Sin esa carpeta no hay detección de persona.

## Estructura

- `dj-ascii-cam.html` — la app.
- `start.command` — lanzador offline para **macOS**.
- `start.bat` — lanzador offline para **Windows**.
- `serve.ps1` — servidor de respaldo para Windows sin Python (PowerShell).
- `vendor/mediapipe/` — motor de segmentación persona/fondo (local, no requiere internet).
