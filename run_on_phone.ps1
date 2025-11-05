# Flutter Run on Phone Script
# This script will help you run your Flutter app on a connected device

Write-Host "Checking for connected devices..." -ForegroundColor Cyan
flutter devices

Write-Host "`nNOTE: For iPhone, you need a Mac with Xcode." -ForegroundColor Yellow
Write-Host "For Android, make sure:" -ForegroundColor Yellow
Write-Host "  1. USB Debugging is enabled in Developer Options" -ForegroundColor Yellow
Write-Host "  2. Your phone is connected via USB" -ForegroundColor Yellow
Write-Host "  3. You've accepted the USB debugging prompt on your phone" -ForegroundColor Yellow
Write-Host ""

$device = Read-Host "Enter device type (android/ios/auto). Press Enter for auto-detect"

if ($device -eq "ios") {
    Write-Host "Running on iOS device..." -ForegroundColor Cyan
    flutter run -d ios
} elseif ($device -eq "android") {
    Write-Host "Running on Android device..." -ForegroundColor Cyan
    flutter run -d android
} else {
    Write-Host "Auto-detecting device..." -ForegroundColor Cyan
    flutter run
}

