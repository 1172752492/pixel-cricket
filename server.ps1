$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add('http://localhost:8000/')
$listener.Start()
Write-Host 'Server started on http://localhost:8000/'

while ($listener.IsListening) {
    $context = $listener.GetContext()
    $req = $context.Request
    $res = $context.Response

    $path = $req.Url.LocalPath
    if ($path -eq '/') { $path = '/index.html' }

    $filePath = Join-Path $PSScriptRoot $path.TrimStart('/')

    if (Test-Path $filePath -PathType Leaf) {
        $bytes = [System.IO.File]::ReadAllBytes($filePath)
        $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
        $contentType = 'application/octet-stream'
        switch ($ext) {
            '.html' { $contentType = 'text/html; charset=utf-8' }
            '.js'   { $contentType = 'application/javascript' }
            '.css'  { $contentType = 'text/css' }
            '.json' { $contentType = 'application/json' }
            '.png'  { $contentType = 'image/png' }
            '.jpg'  { $contentType = 'image/jpeg' }
        }
        $res.ContentType = $contentType
        $res.ContentLength64 = $bytes.Length
        $res.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
        $res.StatusCode = 404
    }
    $res.OutputStream.Close()
}
