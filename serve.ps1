# DJ ASCII Cam - servidor estatico local para Windows (sin internet).
# Usado como respaldo por start.bat cuando no hay Python. PowerShell viene en todo Windows.
param([int]$Port = 8177)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$mime = @{
  ".html"="text/html; charset=utf-8"; ".js"="text/javascript"; ".css"="text/css";
  ".json"="application/json"; ".png"="image/png"; ".jpg"="image/jpeg";
  ".wasm"="application/wasm";                 # necesario para WebAssembly.instantiateStreaming
  ".tflite"="application/octet-stream"; ".data"="application/octet-stream";
  ".binarypb"="application/octet-stream"
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
try { $listener.Start() }
catch {
  Write-Host "No se pudo iniciar el servidor (permisos de Windows). Instala Python desde https://www.python.org y usa start.bat de nuevo."
  exit 1
}
Write-Host "Servidor local en http://localhost:$Port/  (cierra esta ventana para detener)"

while ($listener.IsListening) {
  try {
    $ctx  = $listener.GetContext()
    $path = $ctx.Request.Url.LocalPath
    if ($path -eq "/") { $path = "/dj-ascii-cam.html" }
    $rel  = ($path.TrimStart("/") -replace "/","\")
    $file = Join-Path $root $rel
    if (Test-Path $file -PathType Leaf) {
      $bytes = [System.IO.File]::ReadAllBytes($file)
      $ext = [System.IO.Path]::GetExtension($file).ToLower()
      if ($mime.ContainsKey($ext)) { $ctx.Response.ContentType = $mime[$ext] }
      $ctx.Response.ContentLength64 = $bytes.Length
      $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
      $ctx.Response.StatusCode = 404
    }
    $ctx.Response.OutputStream.Close()
  } catch { }
}
