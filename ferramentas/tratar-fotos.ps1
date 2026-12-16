param([string]$src,[string]$dst)
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force $dst | Out-Null
$codec=[System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | ? MimeType -eq 'image/jpeg'
$ep=New-Object System.Drawing.Imaging.EncoderParameters 1
$ep.Param[0]=New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality),([long]82)

function Out-Crop($name,$out,$cx,$cy,$ratio,$maxW,$bright=1.0,$contrast=1.0,$sat=1.0,$zoom=1.0){
  $i=[System.Drawing.Image]::FromFile((Join-Path $src $name))
  # largest crop of given ratio (w/h), centered at fractional cx,cy, optionally zoomed in
  $w=$i.Width; $h=[int]($w/$ratio)
  if($h -gt $i.Height){ $h=$i.Height; $w=[int]($h*$ratio) }
  $w=[int]($w/$zoom); $h=[int]($h/$zoom)
  $x=[int]([math]::Min([math]::Max($cx*$i.Width-$w/2,0),$i.Width-$w))
  $y=[int]([math]::Min([math]::Max($cy*$i.Height-$h/2,0),$i.Height-$h))
  $ow=[math]::Min($maxW,$w); $oh=[int]($ow/$ratio)
  $b=New-Object System.Drawing.Bitmap $ow,$oh
  $g=[System.Drawing.Graphics]::FromImage($b)
  $g.InterpolationMode='HighQualityBicubic'; $g.SmoothingMode='HighQuality'; $g.PixelOffsetMode='HighQuality'
  # colour matrix: saturation + contrast + brightness
  $lr=0.2126;$lg=0.7152;$lb=0.0722;$s=$sat
  $sr=(1-$s)*$lr;$sg=(1-$s)*$lg;$sb=(1-$s)*$lb
  $c=$contrast*$bright; $t=(1-$contrast)/2
  $m=New-Object System.Drawing.Imaging.ColorMatrix
  $m.Matrix00=($sr+$s)*$c; $m.Matrix01=$sr*$c; $m.Matrix02=$sr*$c
  $m.Matrix10=$sg*$c; $m.Matrix11=($sg+$s)*$c; $m.Matrix12=$sg*$c
  $m.Matrix20=$sb*$c; $m.Matrix21=$sb*$c; $m.Matrix22=($sb+$s)*$c
  $m.Matrix33=1; $m.Matrix40=$t; $m.Matrix41=$t; $m.Matrix42=$t; $m.Matrix44=1
  $ia=New-Object System.Drawing.Imaging.ImageAttributes; $ia.SetColorMatrix($m)
  $g.DrawImage($i,(New-Object System.Drawing.Rectangle 0,0,$ow,$oh),$x,$y,$w,$h,[System.Drawing.GraphicsUnit]::Pixel,$ia)
  $b.Save((Join-Path $dst $out),$codec,$ep)
  $g.Dispose();$b.Dispose();$i.Dispose()
  "{0} <- {1} crop {2}x{3}@{4},{5}" -f $out,$name,$w,$h,$x,$y
}
# hero: product scene, cut off the baked-in headline at the top
Out-Crop 'ChatGPT-Image-18-de-mai.-de-2026-15_41_18.png' 'hero.jpg' 0.5 0.6 2.2 1600 1.0 1.04 1.0
# products, all 4:5, product centred
Out-Crop 'alfajor-negro.jpg'    'p-alfajor.jpg'   0.5 0.5 0.8 720
Out-Crop 'bocadito-2.jpg'       'p-bocadito.jpg'  0.5 0.5 0.8 720
Out-Crop 'chocolleta.jpg'       'p-chocolleta.jpg' 0.55 0.5 0.8 720
Out-Crop 'drageas.jpg'          'p-drageas.jpg'   0.55 0.55 0.8 720
Out-Crop 'choco-quente2-1.jpg'  'p-quente.jpg'    0.5 0.55 0.8 720
Out-Crop 'choco-pistache.jpg'   'p-pistache.jpg'  0.5 0.45 0.8 720
Out-Crop 'drageas-pote.jpg'     'p-pote.jpg'      0.5 0.55 0.8 720
Out-Crop 'choco-branco.jpg'     'p-branco.jpg'    0.5 0.45 0.8 720
# stores (WhatsApp photos): 4:3, gentle lift in contrast and colour
Out-Crop 'IMG-20250127-WA0012.jpg' 'loja-gramado.jpg' 0.5 0.5 1.333 1000 1.03 1.08 1.08
Out-Crop 'IMG-20250127-WA0014.jpg' 'loja-fabrica.jpg' 0.5 0.45 1.333 1000 1.04 1.08 1.06
# store interior
Out-Crop 'Mukli-ambientadas-147-1.jpg' 'interior.jpg' 0.5 0.5 1.5 1400
