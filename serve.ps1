# Serves the app in .\docs on http://localhost:<Port>/ (this computer only) and opens it in Edge or Chrome.
# Web Bluetooth needs a secure page, and localhost counts as one.
param([int]$Port = 8765, [switch]$NoBrowser)

$root = Join-Path $PSScriptRoot 'docs'
$url = "http://localhost:$Port/"
$types = @{ '.html' = 'text/html; charset=utf-8'; '.webmanifest' = 'application/manifest+json'; '.png' = 'image/png'; '.js' = 'text/javascript; charset=utf-8'; '.css' = 'text/css; charset=utf-8' }

function Open-App {
    $candidates = @(
        "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
        "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
        "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
        "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
        "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
    )
    $exe = $candidates | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
    if ($exe) { Start-Process $exe "--app=$url" }
    else { Write-Host "Edge or Chrome not found. Open $url in a browser with Web Bluetooth."; Start-Process $url }
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($url)
try { $listener.Start() }
catch {
    Write-Host "Port $Port is already in use - the app is probably running already."
    if (-not $NoBrowser) { Open-App }
    exit
}
Write-Host "Walking pad app: $url   (close this window to stop it)"
if (-not $NoBrowser) { Open-App }

try {
    while ($listener.IsListening) {
        $task = $listener.GetContextAsync()
        while (-not $task.AsyncWaitHandle.WaitOne(250)) { }
        $ctx = $task.GetAwaiter().GetResult()
        try {
            $name = $ctx.Request.Url.AbsolutePath.TrimStart('/')
            if ($name -eq '') { $name = 'index.html' }
            $file = Join-Path $root $name
            $type = $types[[System.IO.Path]::GetExtension($name)]
            # Only plain file names of known types inside .\docs are served.
            if ($name -match '^[\w.-]+$' -and $type -and (Test-Path -LiteralPath $file -PathType Leaf)) {
                $bytes = [System.IO.File]::ReadAllBytes($file)
                $ctx.Response.ContentType = $type
                $ctx.Response.Headers['Cache-Control'] = 'no-cache'
                $ctx.Response.ContentLength64 = $bytes.Length
                $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
            } else {
                $ctx.Response.StatusCode = 404
            }
        } catch {
            Write-Host "Request failed: $($_.Exception.Message)"
        } finally {
            $ctx.Response.Close()
        }
    }
} finally {
    $listener.Stop()
}
