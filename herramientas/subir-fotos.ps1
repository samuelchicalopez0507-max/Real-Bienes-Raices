<#
    Sube las fotos al almacenamiento de Supabase.

    La clave secreta se pide aqui y se queda solo en esta ventana: no se
    escribe en ningun archivo, no queda en el historial de comandos y se
    borra al terminar.

    Uso:   .\herramientas\subir-fotos.ps1
#>

$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)

Write-Host ""
Write-Host "  Subir fotos a Supabase" -ForegroundColor Cyan
Write-Host "  ----------------------" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Necesitas la clave SECRETA del proyecto:"
Write-Host "  Supabase > Project Settings > API Keys > Secret keys" -ForegroundColor DarkGray
Write-Host ""
Write-Host "  No se vera mientras la pegas. Es normal." -ForegroundColor DarkGray
Write-Host ""

$segura = Read-Host "  Clave secreta" -AsSecureString
if ($segura.Length -eq 0) { Write-Host "`n  No escribiste nada. Cancelado.`n" -ForegroundColor Yellow; exit 1 }

$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($segura)
try {
    $env:SUPABASE_URL         = "https://plyeclqhxkgemfdhanqa.supabase.co"
    $env:SUPABASE_SERVICE_KEY = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr)

    Write-Host ""
    node herramientas/subir-fotos.js @args
    $codigo = $LASTEXITCODE
}
finally {
    # La clave desaparece pase lo que pase, incluso si se interrumpe.
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
    Remove-Item Env:SUPABASE_SERVICE_KEY -ErrorAction SilentlyContinue
    Remove-Item Env:SUPABASE_URL         -ErrorAction SilentlyContinue
}

Write-Host ""
if ($codigo -eq 0) {
    Write-Host "  Listo. Revisa la web: las fotos ya salen del almacenamiento." -ForegroundColor Green
} else {
    Write-Host "  Se corto. Vuelve a lanzarlo: no repite lo ya subido." -ForegroundColor Yellow
}
Write-Host ""
exit $codigo
