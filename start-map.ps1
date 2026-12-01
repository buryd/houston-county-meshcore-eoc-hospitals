# Serves this folder at http://127.0.0.1:8877 so the map page can load street tiles.
# Uses Windows PowerShell only. Python is not required.
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$port = 8877
$url = "http://127.0.0.1:$port/"

if (-not (Test-Path (Join-Path $root "index.html"))) {
    Write-Host "index.html is missing from this folder."
    Write-Host "Put start-map.bat, start-map.ps1, and index.html in the same folder."
    Read-Host "Press Enter to close"
    exit 1
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($url)
try {
    $listener.Start()
} catch {
    Write-Host "Could not start the map server on $url"
    Write-Host $_.Exception.Message
    Write-Host "Another program may already be using port $port."
    Read-Host "Press Enter to close"
    exit 1
}

Start-Process $url
Write-Host "Houston County MeshCore map"
Write-Host "Serving: $root"
Write-Host "Open:    $url"
Write-Host "Leave this window open while you use the map."
Write-Host "Press Ctrl+C to stop."
Write-Host ""

$types = @{
    ".html" = "text/html; charset=utf-8"
    ".htm"  = "text/html; charset=utf-8"
    ".css"  = "text/css; charset=utf-8"
    ".js"   = "application/javascript; charset=utf-8"
    ".json" = "application/json; charset=utf-8"
    ".png"  = "image/png"
    ".jpg"  = "image/jpeg"
    ".jpeg" = "image/jpeg"
    ".gif"  = "image/gif"
    ".svg"  = "image/svg+xml"
    ".ico"  = "image/x-icon"
    ".txt"  = "text/plain; charset=utf-8"
    ".md"   = "text/plain; charset=utf-8"
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $rel = [Uri]::UnescapeDataString($request.Url.AbsolutePath.TrimStart("/"))
        if ([string]::IsNullOrWhiteSpace($rel)) { $rel = "index.html" }
        $rel = $rel -replace "/", [IO.Path]::DirectorySeparatorChar
        $path = [IO.Path]::GetFullPath((Join-Path $root $rel))

        if (-not $path.StartsWith($root, [StringComparison]::OrdinalIgnoreCase)) {
            $response.StatusCode = 403
            $response.Close()
            continue
        }

        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            $response.StatusCode = 404
            $bytes = [Text.Encoding]::UTF8.GetBytes("Not found")
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            $response.Close()
            continue
        }

        $ext = [IO.Path]::GetExtension($path).ToLowerInvariant()
        $response.ContentType = $(if ($types.ContainsKey($ext)) { $types[$ext] } else { "application/octet-stream" })
        $bytes = [IO.File]::ReadAllBytes($path)
        $response.ContentLength64 = $bytes.Length
        $response.OutputStream.Write($bytes, 0, $bytes.Length)
        $response.Close()
    }
} finally {
    $listener.Stop()
    $listener.Close()
}
