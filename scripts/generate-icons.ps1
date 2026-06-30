param(
  [string]$PublicDirectory = (Join-Path $PSScriptRoot "..\public")
)

Add-Type -AssemblyName System.Drawing
$iconDirectory = Join-Path $PublicDirectory "icon"
New-Item -ItemType Directory -Force -Path $iconDirectory | Out-Null

function New-GloveIcon([int]$Size, [string]$Path) {
  $bitmap = [System.Drawing.Bitmap]::new($Size, $Size)
  $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
  $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $graphics.Clear([System.Drawing.Color]::White)

  $scale = $Size / 100.0
  $lineWidth = [Math]::Max(1.0, 3.5 * $scale)
  $outline = [System.Drawing.Pen]::new(
    [System.Drawing.Color]::FromArgb(84, 90, 98),
    $lineWidth
  )
  $silver = [System.Drawing.SolidBrush]::new(
    [System.Drawing.Color]::FromArgb(224, 227, 231)
  )
  $darkSilver = [System.Drawing.SolidBrush]::new(
    [System.Drawing.Color]::FromArgb(157, 163, 171)
  )

  $palm = [System.Drawing.RectangleF]::new(29 * $scale, 36 * $scale, 48 * $scale, 42 * $scale)
  $wrist = [System.Drawing.RectangleF]::new(38 * $scale, 74 * $scale, 31 * $scale, 16 * $scale)
  $fingers = @(
    [System.Drawing.RectangleF]::new(30 * $scale, 17 * $scale, 11 * $scale, 31 * $scale),
    [System.Drawing.RectangleF]::new(42 * $scale, 10 * $scale, 11 * $scale, 38 * $scale),
    [System.Drawing.RectangleF]::new(54 * $scale, 14 * $scale, 11 * $scale, 34 * $scale),
    [System.Drawing.RectangleF]::new(66 * $scale, 22 * $scale, 10 * $scale, 27 * $scale)
  )
  $thumb = [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new(31 * $scale, 48 * $scale),
    [System.Drawing.PointF]::new(20 * $scale, 38 * $scale),
    [System.Drawing.PointF]::new(12 * $scale, 46 * $scale),
    [System.Drawing.PointF]::new(30 * $scale, 66 * $scale)
  )

  foreach ($finger in $fingers) {
    $graphics.FillRectangle($silver, $finger)
    $graphics.DrawRectangle($outline, $finger.X, $finger.Y, $finger.Width, $finger.Height)
  }
  $graphics.FillPolygon($silver, $thumb)
  $graphics.DrawPolygon($outline, $thumb)
  $graphics.FillRectangle($silver, $palm)
  $graphics.DrawRectangle($outline, $palm.X, $palm.Y, $palm.Width, $palm.Height)
  $graphics.FillRectangle($darkSilver, $wrist)
  $graphics.DrawRectangle($outline, $wrist.X, $wrist.Y, $wrist.Width, $wrist.Height)
  $bitmap.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)

  $darkSilver.Dispose()
  $silver.Dispose()
  $outline.Dispose()
  $graphics.Dispose()
  $bitmap.Dispose()
}

foreach ($size in 16, 32, 48, 96, 128) {
  New-GloveIcon $size (Join-Path $iconDirectory "$size.png")
}
New-GloveIcon 128 (Join-Path $PublicDirectory "logo.png")
