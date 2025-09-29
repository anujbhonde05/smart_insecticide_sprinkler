# Farmer App Quick Setup Script

Write-Host "🌾 Smart Farmer App - Quick Setup" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green

# Check if Flutter is installed
Write-Host "`n1. Checking Flutter installation..." -ForegroundColor Yellow
if (Get-Command flutter -ErrorAction SilentlyContinue) {
    flutter --version
    Write-Host "✓ Flutter is installed" -ForegroundColor Green
} else {
    Write-Host "❌ Flutter is not installed. Please install Flutter first:" -ForegroundColor Red
    Write-Host "   https://docs.flutter.dev/get-started/install" -ForegroundColor Red
    exit 1
}

# Check if we're in the right directory
Write-Host "`n2. Checking project directory..." -ForegroundColor Yellow
if (Test-Path "pubspec.yaml") {
    Write-Host "✓ Found pubspec.yaml - in correct directory" -ForegroundColor Green
} else {
    Write-Host "❌ pubspec.yaml not found. Please run this script from the farmer_app directory" -ForegroundColor Red
    exit 1
}

# Install dependencies
Write-Host "`n3. Installing Flutter dependencies..." -ForegroundColor Yellow
flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    exit 1
}

# Check for connected devices
Write-Host "`n4. Checking for connected devices..." -ForegroundColor Yellow
flutter devices

# Final instructions
Write-Host "`n🎉 Setup Complete!" -ForegroundColor Green
Write-Host "==================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Connect an Android device or start an emulator" -ForegroundColor White
Write-Host "2. Run: flutter run" -ForegroundColor White
Write-Host ""
Write-Host "Demo credentials:" -ForegroundColor Cyan
Write-Host "- Username: Any non-empty text" -ForegroundColor White
Write-Host "- Password: Minimum 4 characters" -ForegroundColor White
Write-Host ""
Write-Host "📚 Don't forget to check out:" -ForegroundColor Cyan
Write-Host "- README.md - Complete project documentation" -ForegroundColor White
Write-Host "- learn-dart.md - Comprehensive Flutter learning guide" -ForegroundColor White
Write-Host "- UI_FLOW_WIREFRAMES.md - App design and flow" -ForegroundColor White
Write-Host ""
Write-Host "Happy farming! 🚜" -ForegroundColor Green