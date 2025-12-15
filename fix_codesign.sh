#!/bin/bash

# Script to fix code signing issues for Flutter iOS builds

echo "🔧 Fixing code signing issues..."

# 1. Clean build artifacts
echo "📦 Cleaning build artifacts..."
cd "$(dirname "$0")"
flutter clean
rm -rf build/ios .dart_tool/flutter_build
rm -rf ios/Pods ios/Podfile.lock

# 2. Get dependencies
echo "📥 Getting dependencies..."
flutter pub get

# 3. Install pods
echo "📦 Installing CocoaPods..."
cd ios
export LANG=en_US.UTF-8
pod install
cd ..

# 4. Check keychain status
echo "🔐 Checking keychain status..."
echo "Available code signing identities:"
security find-identity -v -p codesigning

echo ""
echo "⚠️  If the build still fails with errSecInternalComponent:"
echo "1. Unlock your keychain by running: security unlock-keychain ~/Library/Keychains/login.keychain-db"
echo "2. Or unlock it via Keychain Access app"
echo "3. Make sure the keychain is set to allow access without confirmation for the signing identity"
echo ""
echo "🚀 Attempting build..."
flutter build ios --debug

