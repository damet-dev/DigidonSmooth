param([string]$Destination = (Join-Path $PSScriptRoot 'assets\branding'))
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
function New-RoundedPath($x, $y, $w, $h, $r) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = 2 * $r
    $p.AddArc($x,$y,$d,$d,180,90)
    $p.AddArc(($x+$w-$d),$y,$d,$d,270,90)
    $p.AddArc(($x+$w-$d),($y+$h-$d),$d,$d,0,90)
    $p.AddArc($x,($y+$h-$d),$d,$d,90,90)
    $p.CloseFigure()
    return $p
}
function New-Color($hex) { return [System.Drawing.ColorTranslator]::FromHtml($hex) }
function Draw-Label($g, $value, $size, $x, $y, $color, $weight) {
    $font = New-Object System.Drawing.Font('Segoe UI', $size, $weight, [System.Drawing.GraphicsUnit]::Pixel)
    $brush = New-Object System.Drawing.SolidBrush((New-Color $color))
    $g.DrawString($value,$font,$brush,[single]$x,[single]$y)
    $brush.Dispose(); $font.Dispose()
}
function Draw-Preview($g, $file, $x, $y, $w, $h, $radius) {
    $path = New-RoundedPath $x $y $w $h $radius
    $shadow = New-RoundedPath $x ($y+12) $w $h $radius
    $shade = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(95,0,0,0))
    $g.FillPath($shade,$shadow)
    $state = $g.Save(); $g.SetClip($path)
    $im = [System.Drawing.Image]::FromFile($file)
    $g.DrawImage($im,[System.Drawing.Rectangle]::new($x,$y,$w,$h))
    $g.Restore($state)
    $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(85,210,215,255),1)
    $g.DrawPath($pen,$path)
    $pen.Dispose(); $im.Dispose(); $shade.Dispose(); $shadow.Dispose(); $path.Dispose()
}
$bitmap = New-Object System.Drawing.Bitmap(1440,720)
$g = [System.Drawing.Graphics]::FromImage($bitmap)
$g.SmoothingMode = 'AntiAlias'; $g.InterpolationMode = 'HighQualityBicubic'; $g.TextRenderingHint = 'AntiAliasGridFit'
$rect = [System.Drawing.Rectangle]::new(0,0,1440,720)
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect,(New-Color '#111421'),(New-Color '#34254e'),25)
$g.FillRectangle($bg,$rect); $bg.Dispose()
for ($i=0; $i -lt 8; $i++) {
    $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb((20+$i*3),145,132,255),1)
    $g.DrawArc($pen,(800-$i*35),(-440-$i*23),(980+$i*58),(920+$i*43),12,150)
    $pen.Dispose()
}
$accent = New-Object System.Drawing.SolidBrush((New-Color '#8b82f8'))
foreach ($xy in @(@(66,63),@(84,63),@(66,81),@(84,81))) {
    $p = New-RoundedPath $xy[0] $xy[1] 14 14 4
    $g.FillPath($accent,$p); $p.Dispose()
}
$accent.Dispose()
Draw-Label $g 'WINDOWS  /  DESKTOP' 16 118 67 '#bcb7ff' ([System.Drawing.FontStyle]::Bold)
Draw-Label $g 'DigidonSmooth' 72 60 142 '#f4f3ff' ([System.Drawing.FontStyle]::Bold)
Draw-Label $g 'Рабочий стол в плавном ритме' 29 65 244 '#d6d3f5' ([System.Drawing.FontStyle]::Regular)
Draw-Label $g 'Док, островок и быстрые инструменты' 21 66 303 '#aba9c6' ([System.Drawing.FontStyle]::Regular)
Draw-Label $g 'для персональной настройки Windows 11.' 21 66 334 '#aba9c6' ([System.Drawing.FontStyle]::Regular)
$shots = Join-Path $PSScriptRoot 'assets\screenshots'
Draw-Preview $g (Join-Path $shots 'settings-five.png') 810 44 554 404 20
Draw-Preview $g (Join-Path $shots 'dock.png') 66 514 1308 89 18
Draw-Label $g 'SMOOTH FIVE     /     НАСТРАИВАЕМЫЕ ПАНЕЛИ' 14 67 467 '#bdb7ff' ([System.Drawing.FontStyle]::Bold)
Draw-Label $g 'Оригинальный проект Smooth  ·  Модификация damet-dev' 15 67 646 '#b7b2d0' ([System.Drawing.FontStyle]::Regular)
$bitmap.Save((Join-Path $Destination 'hero.png'),[System.Drawing.Imaging.ImageFormat]::Png)
$social = New-Object System.Drawing.Bitmap(1280,640)
$sg = [System.Drawing.Graphics]::FromImage($social); $sg.InterpolationMode = 'HighQualityBicubic'
$sg.DrawImage($bitmap,0,0,1280,640)
$social.Save((Join-Path $Destination 'social-preview.png'),[System.Drawing.Imaging.ImageFormat]::Png)
$sg.Dispose(); $social.Dispose(); $g.Dispose(); $bitmap.Dispose()
