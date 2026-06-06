$dir = Get-Location
$filePath = Join-Path $dir 'index.html'
$html = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)
$matches2 = [regex]::Matches($html, '<script>([\s\S]*?)</script>')
foreach ($m in $matches2) {
  $js = $m.Groups[1].Value
  $tmp = Join-Path $env:TEMP 'check.js'
  [System.IO.File]::WriteAllText($tmp, $js, [System.Text.Encoding]::UTF8)
  Write-Host "Script length: $($js.Length)"
}
$tmp = Join-Path $env:TEMP 'check.js'
$result = node --check $tmp 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "ERROR: $result"
} else {
  Write-Host "Syntax OK"
}
