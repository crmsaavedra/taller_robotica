$basePath = $PSScriptRoot

$files = @(
    "$basePath\instructivo.html",
    "$basePath\pauta_taller\Pauta_Dia_1.html",
    "$basePath\pauta_taller\Pauta_Dia_2.html",
    "$basePath\pauta_taller\Pauta_Dia_3.html",
    "$basePath\pauta_taller\Pauta_Dia_4.html",
    "$basePath\pauta_taller\Pauta_Dia_5.html",
    "$basePath\cronograma\Cronograma_Taller.html",
    "$basePath\pistas_ras\pista1.svg",
    "$basePath\pistas_ras\pista2.svg",
    "$basePath\pistas_ras\pista3.svg",
    "$basePath\pistas_ras\pista4.svg",
    "$basePath\pistas_ras\pista5.svg",
    "$basePath\pistas_ras\pista6.svg"
)

# Buscar msedge
$edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
if (-Not (Test-Path $edgePath)) {
    $edgePath = "msedge"
}

$outDir = "$basePath\pdf"
if (-Not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Force -Path $outDir | Out-Null
}

Write-Host "Iniciando exportacion a PDF de Pautas, Cronograma y Pistas..." -ForegroundColor Cyan

foreach ($file in $files) {
    if (Test-Path $file) {
        $fileName = Split-Path $file -Leaf
        $pdfPath = Join-Path $outDir ([System.IO.Path]::ChangeExtension($fileName, ".pdf"))
        Write-Host "Convirtiendo: $fileName -> $(Split-Path $pdfPath -Leaf)..."
        
        # Opciones base para imprimir
        $argsList = @("--headless", "--disable-gpu", "--print-to-pdf=`"$pdfPath`"", "--no-pdf-header-footer", "--log-level=3", "--disable-logging")
        
        # Solo aplicar '--no-margins' si es una pista SVG. Los HTML necesitan margen normal.
        if ($file -match "\.svg$") {
            $argsList += "--no-margins"
        }
        
        $argsList += "`"$file`""
        
        $process = Start-Process -FilePath $edgePath -ArgumentList $argsList -NoNewWindow -Wait
        Start-Sleep -Milliseconds 1500
    } else {
        Write-Host "No se encontro el archivo: $file" -ForegroundColor Red
    }
}

Write-Host "`n¡Exportacion completada! Todos tus PDFs estan listos en sus respectivas carpetas." -ForegroundColor Green
Write-Host "(No se borraron los archivos originales HTML ni SVG)"
Start-Sleep -Seconds 4
