# coach-server.ps1 — a tiny web server for the Fitness Coach app.
# It listens ONLY on 127.0.0.1 (the "loopback" address: reachable from this computer and nothing else)
# and serves ONLY the file planner.html. It stores nothing, logs nothing, and talks to no outside site.
$ErrorActionPreference = 'Stop'
$root   = Split-Path -Parent $MyInvocation.MyCommand.Path
$port   = 8123
$html   = Join-Path $root 'planner.html'
$pidFile = Join-Path $env:TEMP 'coach-server.pid'   # in your temp folder, not in OneDrive
Set-Content -Path $pidFile -Value $PID

$csp = "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; font-src data:; img-src data: blob:; connect-src http://127.0.0.1:11434 http://localhost:11434; form-action 'none'; base-uri 'none'"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://127.0.0.1:$port/")
try { $listener.Start() } catch {
  Write-Host "Could not start on port $port. Is the coach already running? Run Stop-Coach.bat and try again."
  Start-Sleep -Seconds 6; exit 1
}
Write-Host "Fitness Coach page is being served at http://127.0.0.1:$port/planner.html (this computer only)."
Write-Host "Leave this window open while you use the app. Close it, or run Stop-Coach.bat, to shut down."

while ($listener.IsListening) {
  $ctx = $listener.GetContext(); $req = $ctx.Request; $res = $ctx.Response
  try {
    $hostHeader = $req.Headers['Host']
    if ($hostHeader -ne "127.0.0.1:$port" -and $hostHeader -ne "localhost:$port") { $res.StatusCode = 403 }
    elseif ($req.HttpMethod -ne 'GET') { $res.StatusCode = 405 }
    elseif ($req.Url.AbsolutePath -eq '/' -or $req.Url.AbsolutePath -eq '/planner.html') {
      $bytes = [System.IO.File]::ReadAllBytes($html)
      $res.ContentType = 'text/html; charset=utf-8'
      $res.Headers.Add('Cache-Control', 'no-store')
      $res.Headers.Add('X-Content-Type-Options', 'nosniff')
      $res.Headers.Add('Referrer-Policy', 'no-referrer')
      $res.Headers.Add('Content-Security-Policy', $csp)
      $res.OutputStream.Write($bytes, 0, $bytes.Length)
    }
    elseif ($req.Url.AbsolutePath -eq '/favicon.ico') { $res.StatusCode = 204 }
    else { $res.StatusCode = 404 }
  } catch { try { $res.StatusCode = 500 } catch {} }
  finally { $res.Close() }
}
