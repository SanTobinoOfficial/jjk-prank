#Requires -Version 5.0
# JJK RESTORE - cofa prank natychmiast (bez restartu)
# Uzycie: iwr -useb https://raw.githubusercontent.com/SanTobinoOfficial/jjk-prank/main/restore.ps1 | iex

Set-StrictMode -Off
$ErrorActionPreference = "SilentlyContinue"

Write-Host ""
Write-Host "  [JJK Restore] Cofam prank..." -ForegroundColor Yellow

Add-Type @"
using System.Runtime.InteropServices;
public class R {
    [DllImport("user32.dll", CharSet=CharSet.Auto)]
    public static extern int SystemParametersInfo(int a, int b, string c, int d);
}
"@

$backupFile = "$env:TEMP\jjk_original_wp.txt"

if (Test-Path $backupFile) {
    $wp = (Get-Content $backupFile -Raw).Trim()
    Set-ItemProperty "HKCU:\Control Panel\Desktop" -Name WallPaper      -Value $wp
    Set-ItemProperty "HKCU:\Control Panel\Desktop" -Name WallpaperStyle -Value "10"
    [R]::SystemParametersInfo(20, 0, $wp, 3) | Out-Null
    Write-Host "  [OK] Tapeta przywrocona: $wp" -ForegroundColor Green
} else {
    Write-Host "  [!] Brak backupu - prank nie byl uruchomiony lub juz przywrocono." -ForegroundColor DarkYellow
}

Remove-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -Name "JJKCleanup" -ErrorAction SilentlyContinue
Remove-Item "$env:TEMP\jjk_original_wp.txt"  -Force -ErrorAction SilentlyContinue
Remove-Item "$env:TEMP\jjk_cleanup.ps1"      -Force -ErrorAction SilentlyContinue
Remove-Item "$env:TEMP\toji_domain.bmp"      -Force -ErrorAction SilentlyContinue

Write-Host "  [OK] Cleanup wyrejestrowany z autostartu" -ForegroundColor Green
Write-Host "  [OK] Pliki tymczasowe usuniete"           -ForegroundColor Green
Write-Host ""
Write-Host "  Gotowe! Jesli tapeta sie nie zmienila, kliknij PPM na pulpicie > Odswiez." -ForegroundColor Cyan
Write-Host ""
