param([string]$World = '')
# 讀「媒體連結.txt」與 media_map.json，產生地圖資料包的 riceball:media/apply 函式。
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$mc = Split-Path -Parent $here                      # Prism 實例的 minecraft 資料夾
$world = if ($World) { $World } else { Join-Path $mc 'saves\RiceBall_Carnival_v5' }
$links = @{}
foreach ($line in [IO.File]::ReadAllLines((Join-Path $here '媒體連結.txt'), [Text.Encoding]::UTF8)) {
    $l = $line.Trim()
    if (-not $l -or $l.StartsWith('#')) { continue }
    $i = $l.IndexOf('＝'); if ($i -lt 0) { $i = $l.IndexOf('=') }
    if ($i -lt 1) { continue }
    $links[$l.Substring(0, $i).Trim()] = $l.Substring($i + 1).Trim()
}
$map = [IO.File]::ReadAllText((Join-Path $here 'media_map.json'), [Text.Encoding]::UTF8) | ConvertFrom-Json
$fd = Join-Path $world 'datapacks\riceball_media\data\riceball\functions\media'
New-Item -ItemType Directory -Force $fd | Out-Null
$pm = Join-Path $world 'datapacks\riceball_media\pack.mcmeta'
if (-not (Test-Path $pm)) { [IO.File]::WriteAllText($pm, '{"pack":{"pack_format":15,"description":"RiceBall media links"}}') }
$a = New-Object Collections.Generic.List[string]; $b = New-Object Collections.Generic.List[string]
$n = 0; $miss = @()
foreach ($it in $map) {
    $g = $it.group
    if (-not $links.ContainsKey($g)) { $miss += $g; continue }
    $u = $links[$g].Replace('\', '/').Replace('"', '%22')
    $x, $y, $z = $it.pos
    $a.Add("forceload add $x $z")
    $b.Add("data merge block $x $y $z {url:`"$u`",tick:0L,paused:0b}")
    $b.Add("forceload remove $x $z")
    $n++
}
$a.Add('tellraw @a {"text":"[RiceBall] 正在套用媒體連結…","color":"gold"}')
$a.Add('schedule function riceball:media/apply2 60t')
$b.Add("tellraw @a {`"text`":`"[RiceBall] 已更新 $n 個螢幕／音響`",`"color`":`"green`"}")
$enc = New-Object Text.UTF8Encoding $false
[IO.File]::WriteAllLines((Join-Path $fd 'apply.mcfunction'), $a, $enc)
[IO.File]::WriteAllLines((Join-Path $fd 'apply2.mcfunction'), $b, $enc)
Write-Host "已寫入 $n 個螢幕／音響的連結到：$world"
if ($miss) { Write-Host ("清單裡沒有這些分組（保持原連結）：" + (($miss | Sort-Object -Unique) -join '、')) }
Write-Host '接著到遊戲裡輸入：/reload  然後  /function riceball:media/apply'
