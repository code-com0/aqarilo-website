Add-Type -AssemblyName System.Drawing

$subs = @(
  @{ start = 0; end = 4.5; text = "لسه بتبيع منتجاتك عن طريق بوستات ورسائل واتساب؟" },
  @{ start = 4.7; end = 10.0; text = "طب ليه لحد دلوقتي معندكش موقع إلكتروني خاص بشغلك؟" },
  @{ start = 10.2; end = 13.8; text = "أنا عمر، مبرمج ومطور مواقع إلكترونية." },
  @{ start = 14.0; end = 25.0; text = "بساعد أصحاب المحلات والأنشطة التجارية إنهم يكون عندهم موقع خاص بيهم، يعرضوا عليه منتجاتهم وأسعارهم، ويستقبلوا طلبات عملائهم بسهولة." },
  @{ start = 25.2; end = 35.8; text = "سواء عندك محل ملابس، مطعم، كافيه، أو أي نشاط تجاري، نقدر ننفذ لك موقع مناسب لطبيعة شغلك واحتياجاتك." },
  @{ start = 36.0; end = 47.5; text = "تخيل إن عميلك يقدر يدخل يشوف منتجاتك، يعرف تفاصيلها، ويطلب اللي هو محتاجه من مكان واحد، وفي أي وقت." },
  @{ start = 47.7; end = 57.5; text = "لو عايز تنقل شغلك لمرحلة جديدة وتبدأ تبيع أونلاين بشكل احترافي، ابعتلي رسالة واحكيلي عن نشاطك." },
  @{ start = 57.7; end = 59.6; text = "وخلينا نبدأ نبني موقعك مع بعض." }
)

$fontPath = "C:\Windows\Fonts\arial.ttf"
$fontBoldPath = "C:\Windows\Fonts\arialbd.ttf"
$font = New-Object System.Drawing.Font($fontBoldPath, 46, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)

function Wrap-Arabic([string]$text, [int]$maxChars) {
  $words = $text.Split(' ')
  $lines = New-Object System.Collections.Generic.List[string]
  $current = ""
  foreach ($w in $words) {
    if (($current + " " + $w).Trim().Length -gt $maxChars -and $current.Length -gt 0) {
      $lines.Add($current)
      $current = $w
    } else {
      if ($current.Length -gt 0) { $current += " " }
      $current += $w
    }
  }
  if ($current.Length -gt 0) { $lines.Add($current) }
  return $lines
}

for ($i = 0; $i -lt $subs.Count; $i++) {
  $s = $subs[$i]
  $bmp = New-Object System.Drawing.Bitmap(1080, 1920, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.Clear([System.Drawing.Color]::Transparent)
  $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

  $lines = Wrap-Arabic $s.text 30
  $lineH = 66
  $totalH = $lines.Count * $lineH
  $boxTop = 1560
  $boxH = $totalH + 60

  $brushBg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(150, 0, 0, 0))
  $g.FillRectangle($brushBg, 40, $boxTop, 1000, $boxH)

  $fmt = New-Object System.Drawing.StringFormat
  $fmt.Alignment = [System.Drawing.StringAlignment]::Center
  $fmt.LineAlignment = [System.Drawing.StringAlignment]::Center
  $fmt.FormatFlags = [System.Drawing.StringFormatFlags]::DirectionRightToLeft

  $white = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
  $y = $boxTop + 30
  foreach ($line in $lines) {
    $rect = New-Object System.Drawing.RectangleF(45, $y, 990, $lineH)
    $g.DrawString($line, $font, $white, $rect, $fmt)
    $y += $lineH
  }

  $out = "sub_{0:d2}.png" -f ($i + 1)
  $bmp.Save((Join-Path (Get-Location) $out), [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose(); $white.Dispose(); $brushBg.Dispose()
  Write-Host "$out  $($s.start)-$($s.end)  lines=$($lines.Count)"
}
$font.Dispose()
