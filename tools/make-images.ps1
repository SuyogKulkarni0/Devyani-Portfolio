# Regenerates every optimised image in ../img from the original photo.
# Usage (PowerShell):  .\tools\make-images.ps1
# Input : ..\source\photo-original.jpg   (kept locally, not committed)
# Output: ..\img\hero-desktop.jpg, hero-mobile.jpg, portrait.jpg, avatar.jpg, og.jpg
$root = Split-Path $PSScriptRoot -Parent
$src  = Join-Path $root "source\photo-original.jpg"
$out  = Join-Path $root "img"
New-Item -ItemType Directory -Force $out | Out-Null
Add-Type -AssemblyName System.Drawing
$im    = [System.Drawing.Image]::FromFile($src)
$codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
function Save($x,$y,$w,$h,$ow,$oh,$name,$q){
  $bm = New-Object System.Drawing.Bitmap $ow,$oh
  $g  = [System.Drawing.Graphics]::FromImage($bm)
  $g.InterpolationMode='HighQualityBicubic'; $g.SmoothingMode='HighQuality'; $g.PixelOffsetMode='HighQuality'
  $g.DrawImage($im,[System.Drawing.Rectangle]::new(0,0,$ow,$oh),[System.Drawing.Rectangle]::new($x,$y,$w,$h),'Pixel')
  $p = New-Object System.Drawing.Imaging.EncoderParameters 1
  $p.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality),([long]$q)
  $bm.Save((Join-Path $out $name),$codec,$p); $g.Dispose(); $bm.Dispose()
}
$W=$im.Width; $H=$im.Height                      # source is 1672x941
Save 0 0 $W $H $W $H "hero-desktop.jpg" 82       # wide banner for desktop hero
$mw=[int]($H*0.8); $mx=[math]::Min($W-$mw,773)   # 4:5 crop centred on the face for phones
Save $mx 0 $mw $H $mw $H "hero-mobile.jpg" 84
Save 800 20 700 808 700 808 "portrait.jpg" 86    # face + shoulders for the hexagon
Save 960 60 380 380 240 240 "avatar.jpg" 88      # small round avatar (contact section)
Save 480 0 1192 626 1200 630 "og.jpg" 82         # 1200x630 social share preview
$im.Dispose()
Get-ChildItem $out | Select-Object Name,@{n='KB';e={[int]($_.Length/1KB)}}
