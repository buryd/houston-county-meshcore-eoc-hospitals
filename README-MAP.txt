Houston County MeshCore map
===========================

Gmail blocks .bat and .ps1 files. This package has only the map page
and these instructions.

Easiest: open the live map online (no download)
----------------------------------------------
https://buryd.github.io/houston-county-meshcore-eoc-hospitals/

Or open the project on GitHub:
https://github.com/buryd/houston-county-meshcore-eoc-hospitals

Run the map on this computer (Windows)
--------------------------------------
1. Unzip so index.html is in its own folder.
2. Click in the folder path bar, type powershell, press Enter.
3. Paste this whole block and press Enter:

$root = Get-Location
$url = 'http://127.0.0.1:8877/'
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add($url)
$l.Start()
Start-Process $url
Write-Host "Map at $url  Leave this window open. Ctrl+C to stop."
while ($l.IsListening) {
  $c = $l.GetContext()
  $rel = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/'))
  if ([string]::IsNullOrWhiteSpace($rel)) { $rel = 'index.html' }
  $path = [IO.Path]::GetFullPath((Join-Path $root $rel))
  if (-not $path.StartsWith("$root", [StringComparison]::OrdinalIgnoreCase) -or -not (Test-Path -LiteralPath $path -PathType Leaf)) {
    $c.Response.StatusCode = 404; $c.Response.Close(); continue
  }
  $bytes = [IO.File]::ReadAllBytes($path)
  $c.Response.ContentType = 'text/html; charset=utf-8'
  $c.Response.ContentLength64 = $bytes.Length
  $c.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  $c.Response.Close()
}

4. Leave that PowerShell window open while you use the map.
5. Do not double-click index.html. Use http://127.0.0.1:8877

You need an internet connection for the street map tiles.
