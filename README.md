# KEYNOVA

Bangla + English keyboard for Android and iOS.

## Platforms
- Android: Kotlin, Jetpack Compose, Android Input Method Service.
- iOS: SwiftUI containing app and UIKit Custom Keyboard Extension.
- The initial iOS keyboard is offline-first and does not request Full Access.

## Build iOS
Install Xcode and XcodeGen, then run:
- brew install xcodegen
- xcodegen generate
- Open KEYNOVA.xcodeproj in Xcode

GitHub Actions workflow: KEYNOVA iOS Build. It builds for the iOS Simulator only. It does not produce a signed App Store IPA.

## Enable on iPhone
1. Install the KEYNOVA containing app.
2. Settings → General → Keyboard → Keyboards → Add New Keyboard.
3. Select KEYNOVA.
4. In any text field, hold the Globe key and select KEYNOVA.

## App Store
Requires Apple Developer Program membership, explicit App ID and bundle identifiers, distribution signing, an App Store Connect app record, screenshots, privacy disclosures, and App Review approval. Never commit signing certificates, provisioning profiles, API private keys, or passwords.

## Current iOS scope
The initial iOS foundation includes the containing app, a basic Bangla/English character keyboard, language toggle, delete, space, return, and keyboard switching. Phonetic transliteration, word prediction, autocorrect, theme sharing, AI features, and on-device validation remain future work.
