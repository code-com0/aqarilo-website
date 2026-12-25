$ff = "C:\Users\Iway\Documents\Default Project\tools\ffmpeg\ffmpeg-9.1-essentials_build\bin\ffmpeg.exe"
$in = "omar_lipsync_raw.mp4"
$subs = @(
  @{ f = "sub_01.png"; s = 0; e = 4.5 },
  @{ f = "sub_02.png"; s = 4.7; e = 10.0 },
  @{ f = "sub_03.png"; s = 10.2; e = 13.8 },
  @{ f = "sub_04.png"; s = 14.0; e = 25.0 },
  @{ f = "sub_05.png"; s = 25.2; e = 35.8 },
  @{ f = "sub_06.png"; s = 36.0; e = 47.5 },
  @{ f = "sub_07.png"; s = 47.7; e = 57.5 },
  @{ f = "sub_08.png"; s = 57.7; e = 59.6 }
)
$args = @("-y", "-i", $in)
foreach ($s in $subs) { $args += @("-i", $s.f) }
$fc = "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,zoompan=z='min(zoom+0.0003,1.05)':d=1:s=1080x1920:fps=30[v0]"
for ($i = 0; $i -lt $subs.Count; $i++) {
  $s = $subs[$i]
  $out = "[v$($i+1)]"
  $fc += ";[v$i][$($i+1):v]overlay=0:0:enable='between(t,$($s.s),$($s.e))'$out"
}
$args += @("-filter_complex", $fc, "-map", "[v$($subs.Count)]", "-map", "0:a", "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-pix_fmt", "yuv420p", "-c:a", "aac", "-b:a", "128k", "-movflags", "+faststart", "omar_ad_9x16.mp4")
& $ff @args 2>&1 | Select-Object -Last 6
Get-Item "omar_ad_9x16.mp4" | Select-Object Name, Length
