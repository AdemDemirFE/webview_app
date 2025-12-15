# Fixing Code Signing Error (errSecInternalComponent)

The build is failing with `errSecInternalComponent` which indicates a keychain access issue during code signing.

## Quick Fix Options

### Option 1: Unlock Keychain (Recommended)
1. Open **Keychain Access** app (Applications > Utilities)
2. Right-click on **login** keychain
3. Select **Unlock Keychain...**
4. Enter your password
5. Optionally check "Keep keychain unlocked" if you want it to stay unlocked

Or via terminal:
```bash
security unlock-keychain ~/Library/Keychains/login.keychain-db
```

### Option 2: Set Keychain Access Permissions
1. Open **Keychain Access** app
2. Search for certificates containing "Apple Development" or "Mesut DEMIR"
3. Double-click the certificate
4. Expand "Access Control"
5. Select "Allow all applications to access this item" or add specific apps (Xcode, codesign)

### Option 3: Build Without Code Signing (For Testing)
If you just need to test the build without deploying:
```bash
flutter build ios --debug --no-codesign
```

Note: You'll need to manually code sign before deploying to a device.

### Option 4: Use Different Signing Identity
If you have multiple signing identities, you can specify one:
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select the Runner project
3. Go to Signing & Capabilities
4. Try selecting a different team or signing identity

## Current Configuration
- Development Team: P2LK8ZQN62
- Signing Identity: Apple Development: Mesut DEMIR (524HF4Z7KN)
- Code Sign Style: Automatic

## Verification
After applying a fix, verify your signing identities:
```bash
security find-identity -v -p codesigning
```

Then try building again:
```bash
flutter build ios --debug
```

