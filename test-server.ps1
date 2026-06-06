try {
  $r = Invoke-WebRequest -Uri 'http://localhost:8000/' -UseBasicParsing
  Write-Host "StatusCode: $($r.StatusCode)"
  Write-Host "Length: $($r.Content.Length)"
} catch {
  Write-Host "ERROR: $($_.Exception.Message)"
}
