#Requires -Version 5.0
# TAKABA & TOJI SZALEJĄ - JJK Funny Prank dla Windows 11
# github.com/SanTobinoOfficial/jjk-prank
# Uruchomienie: iwr -useb https://raw.githubusercontent.com/SanTobinoOfficial/jjk-prank/main/run.ps1 | iex

Set-StrictMode -Off
$ErrorActionPreference = "SilentlyContinue"

Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms

Add-Type @"
using System;
using System.Runtime.InteropServices;
public class JJKWallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
    public static void Set(string path) { SystemParametersInfo(20, 0, path, 0x01 | 0x02); }
}
public class JJKCursor {
    [DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint u, uint p, IntPtr v, uint f);
    [DllImport("user32.dll")] public static extern IntPtr LoadCursor(IntPtr hInstance, int lpCursorName);
    public static void SetWait()  { var c = LoadCursor(IntPtr.Zero, 32514); SystemParametersInfo(0x57, 0, c, 0); }
    public static void SetNormal(){ var c = LoadCursor(IntPtr.Zero, 32512); SystemParametersInfo(0x57, 0, c, 0); }
}
"@

# BACKUP + CLEANUP PRZY RESTARCIE
$regPath    = "HKCU:\Control Panel\Desktop"
$runKey     = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
$backupFile = "$env:TEMP\jjk_original_wp.txt"
$cleanupPs  = "$env:TEMP\jjk_cleanup.ps1"

$originalWP = (Get-ItemProperty -Path $regPath -Name WallPaper).WallPaper
$originalWP | Out-File -FilePath $backupFile -Encoding UTF8 -Force

@"
`$wp = (Get-Content '$backupFile' -Raw).Trim()
Add-Type @'
using System.Runtime.InteropServices;
public class R { [DllImport("user32.dll",CharSet=CharSet.Auto)] public static extern int SystemParametersInfo(int a,int b,string c,int d); }
'@
[R]::SystemParametersInfo(20,0,`$wp,3)
Set-ItemProperty 'HKCU:\Control Panel\Desktop' -Name WallPaper -Value `$wp
Remove-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name 'JJKCleanup' -ErrorAction SilentlyContinue
Remove-Item '$backupFile' -Force -ErrorAction SilentlyContinue
Remove-Item '$cleanupPs'  -Force -ErrorAction SilentlyContinue
Remove-Item '$env:TEMP\toji_domain.bmp' -Force -ErrorAction SilentlyContinue
"@ | Out-File -FilePath $cleanupPs -Encoding UTF8 -Force

Set-ItemProperty -Path $runKey -Name "JJKCleanup" -Value `
    "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$cleanupPs`""

# TWORZENIE TAPETY
Write-Host ""
Write-Host "  ╔══════════════════════════════════════════╗" -ForegroundColor Red
Write-Host "  ║   TAKABA COMEDIAN TECHNIQUE ACTIVATED    ║" -ForegroundColor Red
Write-Host "  ║         Przejmuję kontrolę...            ║" -ForegroundColor Red
Write-Host "  ╚══════════════════════════════════════════╝" -ForegroundColor Red
Write-Host ""

$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$W = $screen.Width; $H = $screen.Height

$bmp = New-Object System.Drawing.Bitmap($W, $H)
$g   = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode     = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.Clear([System.Drawing.Color]::FromArgb(8, 0, 5))

$grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    (New-Object System.Drawing.Rectangle(0,0,$W,$H)),
    [System.Drawing.Color]::FromArgb(30,90,0,0),
    [System.Drawing.Color]::FromArgb(5,0,0,20), 45.0)
$g.FillRectangle($grad, 0, 0, $W, $H); $grad.Dispose()

$rng = New-Object System.Random
$darkRed = [System.Drawing.Color]::FromArgb(15,120,0,0)
for ($i=0; $i -lt 120; $i++) {
    $p = New-Object System.Drawing.Pen($darkRed,1)
    $g.DrawEllipse($p, $rng.Next(0,$W), $rng.Next(0,$H), $rng.Next(2,60), $rng.Next(2,60))
    $p.Dispose()
}

$fBig   = New-Object System.Drawing.Font("Impact",      90, [System.Drawing.FontStyle]::Bold)
$fMid   = New-Object System.Drawing.Font("Impact",      46, [System.Drawing.FontStyle]::Bold)
$fSub   = New-Object System.Drawing.Font("Arial",       26, [System.Drawing.FontStyle]::Bold)
$fKanji = New-Object System.Drawing.Font("MS Gothic",   40)
$fSmall = New-Object System.Drawing.Font("Consolas",    18, [System.Drawing.FontStyle]::Italic)
$fAscii = New-Object System.Drawing.Font("Consolas",    10, [System.Drawing.FontStyle]::Bold)
$fTiny  = New-Object System.Drawing.Font("Arial",       16)

$bRed   = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220,30,30))
$bWht   = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$bGry   = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(180,180,180))
$bDkR   = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(150,80,0,0))
$bYel   = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,220,50))

function Cx($gr,$t,$f,$b,$y){ $s=$gr.MeasureString($t,$f); $gr.DrawString($t,$f,$b,($W-$s.Width)/2,$y); $s.Height }

$y = 60
Cx $g "DOMAIN EXPANSION" $fBig $bRed $y | Out-Null; $y += 100
Cx $g "MALEVOLENT SHRINE" $fMid $bWht $y | Out-Null; $y += 75

$pl = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(180,0,0),3)
$g.DrawLine($pl,[int]($W*.15),$y,[int]($W*.85),$y); $y += 30

Cx $g "坐殺博刺  穿霊仮廻  呪術廻戦" $fKanji $bGry $y | Out-Null; $y += 80
Cx $g '"Jestem najzabawniejszym człowiekiem na świecie."' $fSub $bYel $y | Out-Null; $y += 55
Cx $g "— Takaba Fumihiko, Comedian Technique User" $fSmall $bGry $y | Out-Null; $y += 80

$tojiArt = @(
    "  ████████╗ ██████╗      ██╗██╗    ███████╗██╗   ██╗███████╗██╗  ██╗██╗ ██████╗ ██╗   ██╗██████╗  ██████╗ ",
    "     ██╔══╝██╔═══██╗     ██║██║    ██╔════╝██║   ██║██╔════╝██║  ██║██║██╔════╝ ██║   ██║██╔══██╗██╔═══██╗",
    "     ██║   ██║   ██║     ██║██║    █████╗  ██║   ██║███████╗███████║██║██║  ███╗██║   ██║██████╔╝██║   ██║",
    "     ██║   ██║   ██║██   ██║██║    ██╔══╝  ██║   ██║╚════██║██╔══██║██║██║   ██║██║   ██║██╔══██╗██║   ██║",
    "     ██║   ╚██████╔╝╚█████╔╝██║    ██║     ╚██████╔╝███████║██║  ██║██║╚██████╔╝╚██████╔╝██║  ██║╚██████╔╝",
    "     ╚═╝    ╚═════╝  ╚════╝ ╚═╝    ╚═╝      ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ "
)
foreach ($l in $tojiArt) {
    $s=$g.MeasureString($l,$fAscii); $g.DrawString($l,$fAscii,$bDkR,($W-$s.Width)/2,$y); $y+=20
}
$y += 30
$g.DrawLine($pl,[int]($W*.15),$y,[int]($W*.85),$y); $y += 30
Cx $g "HEAVENLY RESTRICTION: brak jutjutsu, za to pełna kontrola nad twoim PC" $fSub $bGry $y | Out-Null

$footer = "Spokojnie! To tylko żart  •  Zrestartuj komputer żeby wszystko wróciło do normy  •  github.com/SanTobinoOfficial/jjk-prank"
$sf=$g.MeasureString($footer,$fTiny); $g.DrawString($footer,$fTiny,$bGry,($W-$sf.Width)/2,$H-45)

$pl.Dispose()
foreach ($f in @($fBig,$fMid,$fSub,$fKanji,$fSmall,$fAscii,$fTiny)) { $f.Dispose() }
foreach ($b in @($bRed,$bWht,$bGry,$bDkR,$bYel)) { $b.Dispose() }
$g.Dispose()

$wpPath = "$env:TEMP\toji_domain.bmp"
$bmp.Save($wpPath,[System.Drawing.Imaging.ImageFormat]::Bmp); $bmp.Dispose()

Set-ItemProperty $regPath -Name WallpaperStyle -Value "2"
Set-ItemProperty $regPath -Name TileWallpaper  -Value "0"
[JJKWallpaper]::Set($wpPath)
[JJKCursor]::SetWait() | Out-Null

Write-Host "  [*] Tapeta zmieniona!" -ForegroundColor Red

# DŹWIĘKI
@(@(262,150),@(330,150),@(392,150),@(523,300),@(392,100),@(523,300),@(784,600)) | ForEach-Object {
    [System.Console]::Beep($_[0],$_[1]); Start-Sleep -Milliseconds 50
}
Start-Sleep -Milliseconds 400

# POPUPY W TLE
$popups = @(
    @("DOMAIN EXPANSION!",         "Malevolent Shrine`n`nToji Fushiguro przejął kontrolę nad twoim komputerem!`n`n(zrestartuj żeby cofnąć)")
    @("Comedian Technique!",       "`"Jestem najzabawniejszym człowiekiem na świecie!`"`n`n— Takaba Fumihiko`n`nTwój PC to teraz scena stand-upu.")
    @("HEAVENLY RESTRICTION",      "Toji nie ma jutjutsu...`n`nAle ma pełną kontrolę nad twoją tapetą.`n`n笑")
    @("SUKUNA WAS HERE",           "Oi, nie denerwuj mnie.`n`nCzy twój antywirus to jutjutsu-sorcerer?`nNie? Problem twój.`n`n— Ryomen Sukuna")
    @("Gojo Satoru says:",         "`"Infinity mnie chroni, ale nie twojego pulpitu.`"`n`n👁️  👁️`n`nPrzywróć: zrestartuj komputer")
)

$i = 0
foreach ($p in $popups) {
    $t=$p[0]; $m=$p[1]; $d=$i*3000+500; $i++
    $null = Start-Job -ScriptBlock {
        param($m,$t,$d)
        Start-Sleep -Milliseconds $d
        Add-Type -AssemblyName System.Windows.Forms
        [System.Windows.Forms.MessageBox]::Show($m,$t,
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Warning)
    } -ArgumentList $m,$t,$d
}

Write-Host ""
Write-Host "  ██████████████████████████████████████████████" -ForegroundColor Red
Write-Host "  █   DOMAIN EXPANSION: MALEVOLENT SHRINE      █" -ForegroundColor Red
Write-Host "  ██████████████████████████████████████████████" -ForegroundColor Red
Write-Host ""
Write-Host "  [TAPETA]   Zmieniona na Malevolent Shrine"  -ForegroundColor Red
Write-Host "  [POPUPY]   5 okien z cytatami JJK"          -ForegroundColor Yellow
Write-Host "  [KURSOR]   Heavenly Restriction mode"        -ForegroundColor Magenta
Write-Host "  [CLEANUP]  Aktywny - startuje przy restarcie"-ForegroundColor Green
Write-Host ""
Write-Host "  Cofnij od razu: iwr -useb https://raw.githubusercontent.com/SanTobinoOfficial/jjk-prank/main/restore.ps1 | iex" -ForegroundColor DarkGray
Write-Host "  Cofnij po restarcie: automatycznie" -ForegroundColor DarkGray
Write-Host ""

Start-Sleep -Seconds 18
Get-Job | Stop-Job -PassThru | Remove-Job -Force
[JJKCursor]::SetNormal() | Out-Null

Write-Host "  Gotowe! Nacisnij Enter..." -ForegroundColor Green
$null = Read-Host
