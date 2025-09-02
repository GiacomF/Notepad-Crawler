param ([string] $newPath)

$valuePath = "C:\Users\giacomo.fiumana\Log Archive\Notepad-Crawler\Functions\Core.py"

if(-not $newPath)
{
    Write-Host "Error: You didn't submit any path" -ForegroundColor Red
    return
}

$newValue = $newPath;

try {
    Set-Content -Path $valuePath -Value $newPath -Encoding UTF8
    Write-Host "Path updated to '$newValue'" -ForegroundColor Green
}
catch {
    Write-Host "The procedure encountered an error" -ForegroundColor Red
}