#!/bin/bash
# DJ ASCII Cam - lanzador OFFLINE (servidor local, NO necesita internet).
# Doble clic para iniciar. Cierra la ventana de Terminal para detener el servidor.

cd "$(dirname "$0")" || exit 1
PORT=8177
URL="http://localhost:$PORT/dj-ascii-cam.html"

echo "======================================================"
echo "  DJ ASCII Cam - servidor local (offline)"
echo "  $URL"
echo "  Cierra esta ventana para detener el servidor."
echo "======================================================"

# Abre el navegador cuando el servidor ya responda.
(
  for _ in $(seq 1 40); do
    if curl -s -o /dev/null "http://localhost:$PORT/" 2>/dev/null; then break; fi
    sleep 0.25
  done
  open "$URL"
) &

# Sirve la carpeta con lo que haya disponible (macOS trae python3 o ruby).
if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT"
elif command -v ruby >/dev/null 2>&1; then
  exec ruby -run -e httpd . -p "$PORT"
elif command -v node >/dev/null 2>&1; then
  exec node -e 'const h=require("http"),f=require("fs"),u=require("url"),pa=require("path");const P=+process.argv[1];const T={".html":"text/html",".js":"text/javascript",".wasm":"application/wasm",".tflite":"application/octet-stream",".data":"application/octet-stream",".binarypb":"application/octet-stream"};h.createServer((q,s)=>{let p=decodeURIComponent(u.parse(q.url).pathname);if(p==="/")p="/dj-ascii-cam.html";const fp=pa.join(process.cwd(),p);f.readFile(fp,(e,d)=>{if(e){s.writeHead(404);return s.end("404");}s.writeHead(200,{"Content-Type":T[pa.extname(fp)]||"application/octet-stream"});s.end(d);});}).listen(P,()=>console.log("node server on "+P));' "$PORT"
else
  echo ""
  echo "  ERROR: no encontré python3, ruby ni node en esta Mac."
  echo "  Instala uno para usar el modo offline. Presiona una tecla para cerrar."
  read -r -n1
fi
