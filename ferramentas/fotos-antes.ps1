param([string]$src,[string]$dst)
# Same crops as process.ps1 for the store photos, but with no colour treatment: the "before" side of the comparison.
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force $dst | Out-Null
$codec=[System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | ? MimeType -eq 'image/jpeg'
$ep=New-Object System.Drawing.Imaging.EncoderParameters 1
$ep.Param[0]=New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality),([long]82)
function Out-Plain($name,$out,$cx,$cy,$ratio,$maxW){
  $i=[System.Drawing.Image]::FromFile((Join-Path $src $name))
  $w=$i.Width; $h=[int]($w/$ratio); if($h -gt $i.Height){ $h=$i.Height; $w=[int]($h*$ratio) }
  $x=[int]([math]::Min([math]::Max($cx*$i.Width-$w/2,0),$i.Width-$w)); $y=[int]([math]::Min([math]::Max($cy*$i.Height-$h/2,0),$i.Height-$h))
  $ow=[math]::Min($maxW,$w); $oh=[int]($ow/$ratio)
  $b=New-Object System.Drawing.Bitmap $ow,$oh; $g=[System.Drawing.Graphics]::FromImage($b)
  $g.InterpolationMode='HighQualityBicubic'; $g.PixelOffsetMode='HighQuality'
  $g.DrawImage($i,(New-Object System.Drawing.Rectangle 0,0,$ow,$oh),$x,$y,$w,$h,[System.Drawing.GraphicsUnit]::Pixel)
  $b.Save((Join-Path $dst $out),$codec,$ep); $g.Dispose();$b.Dispose();$i.Dispose(); "$out ok"
}
Out-Plain 'IMG-20250127-WA0012.jpg' 'loja-gramado.jpg' 0.5 0.5 1.333 1000
Out-Plain 'IMG-20250127-WA0014.jpg' 'loja-fabrica.jpg' 0.5 0.45 1.333 1000
