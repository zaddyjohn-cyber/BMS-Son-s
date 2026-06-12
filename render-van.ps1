# Bakes an original BMS & Son's vehicle-wrap (logo + name + phone) onto a licensed white-van photo.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$root = $PSScriptRoot
$src = "$root\assets\_van\12090775.jpg"
$out = "$root\assets\van.jpg"

function C([int]$a,[int]$r,[int]$g,[int]$b){ [System.Drawing.Color]::FromArgb($a,$r,$g,$b) }
function RR($x,$y,$w,$h,$rad){
  $p=New-Object System.Drawing.Drawing2D.GraphicsPath; $d=2*$rad
  $p.AddArc($x,$y,$d,$d,180,90);$p.AddArc($x+$w-$d,$y,$d,$d,270,90);$p.AddArc($x+$w-$d,$y+$h-$d,$d,$d,0,90);$p.AddArc($x,$y+$h-$d,$d,$d,90,90);$p.CloseFigure();return $p
}
function LGB($x,$y,$w,$h,$c1,$c2,$ang){ $r=New-Object System.Drawing.RectangleF($x,$y,[float]$w,[float]$h); New-Object System.Drawing.Drawing2D.LinearGradientBrush($r,$c1,$c2,[single]$ang) }

$img = [System.Drawing.Image]::FromFile($src)
$bmp = New-Object System.Drawing.Bitmap($img.Width,$img.Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode=[System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.InterpolationMode=[System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.TextRenderingHint=[System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
$g.DrawImage($img,0,0,$img.Width,$img.Height)

$navy = C 255 18 38 56
$navy2 = C 255 10 22 34
$orange = C 255 233 110 45
$blue = C 255 47 138 214

# --- vehicle-wrap swoosh (orange over blue), sweeping up to the right along lower side ---
$pblue = New-Object System.Drawing.Pen($blue,15); $pblue.StartCap=[System.Drawing.Drawing2D.LineCap]::Round; $pblue.EndCap=[System.Drawing.Drawing2D.LineCap]::Round
$sp = New-Object System.Drawing.Drawing2D.GraphicsPath; $sp.AddBezier(262,452, 470,432, 600,406, 772,398); $g.DrawPath($pblue,$sp); $pblue.Dispose()
$porange = New-Object System.Drawing.Pen($orange,15); $porange.StartCap=[System.Drawing.Drawing2D.LineCap]::Round; $porange.EndCap=[System.Drawing.Drawing2D.LineCap]::Round
$sp2 = New-Object System.Drawing.Drawing2D.GraphicsPath; $sp2.AddBezier(262,436, 470,416, 600,390, 772,382); $g.DrawPath($porange,$sp2); $sp2.Dispose(); $porange.Dispose()

# --- emblem (navy rounded square: house + flame + snowflake) ---
$ex=290.0; $ey=320.0; $es=78.0
$badge = RR $ex $ey $es $es 18
$bb = LGB $ex $ey $es $es $navy $navy2 60; $g.FillPath($bb,$badge); $bb.Dispose()
$bh = New-Object System.Drawing.Pen((C 70 255 255 255),1.5); $g.DrawPath($bh,$badge); $bh.Dispose(); $badge.Dispose()
# house roof (white)
$roof = New-Object System.Drawing.Drawing2D.GraphicsPath
$roof.AddPolygon([System.Drawing.PointF[]]@((New-Object System.Drawing.PointF(($ex+39),($ey+16))),(New-Object System.Drawing.PointF(($ex+63),($ey+38))),(New-Object System.Drawing.PointF(($ex+15),($ey+38)))))
$wb = New-Object System.Drawing.SolidBrush((C 255 255 255 255)); $g.FillPath($wb,$roof); $roof.Dispose()
# house body
$body = RR ($ex+20) ($ey+38) 38 26 4; $g.FillPath($wb,$body); $body.Dispose(); $wb.Dispose()
# flame (orange, left) + snowflake (blue, right) inside body
$fb = New-Object System.Drawing.SolidBrush($orange)
$flame = New-Object System.Drawing.Drawing2D.GraphicsPath
$flame.AddBezier(($ex+31),($ey+44),($ex+37),($ey+50),($ex+28),($ey+54),($ex+31),($ey+59))
$flame.AddBezier(($ex+31),($ey+59),($ex+34),($ey+61),($ex+38),($ey+58),($ex+36),($ey+53))
$flame.CloseFigure(); $g.FillPath($fb,$flame); $flame.Dispose(); $fb.Dispose()
$psf = New-Object System.Drawing.Pen($blue,2.4); $psf.StartCap=[System.Drawing.Drawing2D.LineCap]::Round; $psf.EndCap=[System.Drawing.Drawing2D.LineCap]::Round
$scx=$ex+47; $scy=$ey+51
for($i=0;$i -lt 3;$i++){ $a=$i*60*[Math]::PI/180; $dx=8*[Math]::Cos($a);$dy=8*[Math]::Sin($a); $g.DrawLine($psf,[single]($scx-$dx),[single]($scy-$dy),[single]($scx+$dx),[single]($scy+$dy)) }
$psf.Dispose()

# --- wordmark + subtitle ---
$fName = New-Object System.Drawing.Font("Segoe UI",27,[System.Drawing.FontStyle]::Bold)
$fSub  = New-Object System.Drawing.Font("Segoe UI",11.5,[System.Drawing.FontStyle]::Bold)
$navyB = New-Object System.Drawing.SolidBrush($navy)
$g.DrawString("BMS & Son's",$fName,$navyB,386,322)
$subB = New-Object System.Drawing.SolidBrush((C 255 70 86 104))
$g.DrawString("H E A T I N G   &   A I R   C O N D I T I O N I N G",$fSub,$subB,390,366)
$fName.Dispose(); $subB.Dispose()

# --- phone pill ---
$pill = RR 388 392 214 30 15; $pb = LGB 388 392 214 30 (C 255 243 141 83) $orange 0; $g.FillPath($pb,$pill); $pb.Dispose(); $pill.Dispose()
$fPh = New-Object System.Drawing.Font("Segoe UI",14,[System.Drawing.FontStyle]::Bold)
$whiteB = New-Object System.Drawing.SolidBrush((C 255 255 255 255))
# phone glyph
$g.FillEllipse($whiteB,400,399,16,16)
$g.DrawString("905-476-9843",$fPh,$whiteB,424,398)
$g.DrawString("TSSA Certified  -  Keswick, ON",$fSub,$navyB,612,400)
$fPh.Dispose(); $fSub.Dispose(); $whiteB.Dispose(); $navyB.Dispose()

$g.Dispose()
$enc=[System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders()|Where-Object{$_.MimeType -eq "image/jpeg"}
$ep=New-Object System.Drawing.Imaging.EncoderParameters 1
$ep.Param[0]=New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality,[int64]88)
$bmp.Save($out,$enc,$ep)
$bmp.Dispose(); $img.Dispose()
Write-Host ("van.jpg -> {0} KB" -f [math]::Round((Get-Item $out).Length/1KB))