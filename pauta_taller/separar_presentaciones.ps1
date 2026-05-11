$source = "..\presentacion.html"
$content = Get-Content $source -Raw -Encoding UTF8

$header = $content.Substring(0, $content.IndexOf("<body>") + 6)
$footer = "`n</body>`n</html>"

$d1Start = $content.IndexOf("<!-- Slide 1 -->")
$d2Start = $content.IndexOf("<!-- Slide 29 -->")
$d3Start = $content.IndexOf("<!-- Slide 51 -->")
$d4Start = $content.IndexOf("<!-- Slide 69 -->")
$d5Start = $content.IndexOf("<!-- Slide 81 -->")
$end = $content.IndexOf("</body>")

$day1 = $content.Substring($d1Start, $d2Start - $d1Start)
$day2 = $content.Substring($d2Start, $d3Start - $d2Start)
$day3 = $content.Substring($d3Start, $d4Start - $d3Start)
$day4 = $content.Substring($d4Start, $d5Start - $d4Start)
$day5 = $content.Substring($d5Start, $end - $d5Start)

$header = $header -replace '"Logos/', '"../Logos/'
$day1 = $day1 -replace '"Logos/', '"../Logos/'
$day1 = $day1 -replace '"pistas_ras/', '"../pistas_ras/'
$day2 = $day2 -replace '"Logos/', '"../Logos/'
$day2 = $day2 -replace '"pistas_ras/', '"../pistas_ras/'
$day3 = $day3 -replace '"Logos/', '"../Logos/'
$day3 = $day3 -replace '"pistas_ras/', '"../pistas_ras/'
$day4 = $day4 -replace '"Logos/', '"../Logos/'
$day4 = $day4 -replace '"pistas_ras/', '"../pistas_ras/'
$day5 = $day5 -replace '"Logos/', '"../Logos/'
$day5 = $day5 -replace '"pistas_ras/', '"../pistas_ras/'

Set-Content -Path "Presentacion_Dia_1.html" -Value ($header + "`n" + $day1 + $footer) -Encoding UTF8
Set-Content -Path "Presentacion_Dia_2.html" -Value ($header + "`n" + $day2 + $footer) -Encoding UTF8
Set-Content -Path "Presentacion_Dia_3.html" -Value ($header + "`n" + $day3 + $footer) -Encoding UTF8
Set-Content -Path "Presentacion_Dia_4.html" -Value ($header + "`n" + $day4 + $footer) -Encoding UTF8
Set-Content -Path "Presentacion_Dia_5.html" -Value ($header + "`n" + $day5 + $footer) -Encoding UTF8

Write-Host "Presentaciones generadas con exito."
Start-Sleep -Seconds 3
