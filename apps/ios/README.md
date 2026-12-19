# OpenCut for iOS

Very early placeholder app. The editor itself is being rewritten — right now this
is a minimal SwiftUI shell that proves the build pipeline and shows the brand.

## Requirements

- macOS with Xcode 15+
- [XcodeGen](https://github.com/yonaskolb/XcodeGen): `brew install xcodegen`

## Running

```sh
cd apps/ios
xcodegen generate        # creates OpenCut.xcodeproj (git-ignored)
open OpenCut.xcodeproj   # select a simulator, hit Run
```

Edit `project.yml` — never the generated `.xcodeproj`.

## Building from the command line (unsigned)

This is what CI does:

```sh
xcodebuild \
  -project OpenCut.xcodeproj \
  -scheme OpenCut \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGN_IDENTITY="" \
  build
```

The resulting `.app` is unsigned. To sideload it you must re-sign it yourself
(e.g. AltStore, Sideloadly, or `codesign` with your own certificate).

## Code signing

No signing certificates or provisioning profiles are kept in this repository.
To build a signed `.ipa` locally, set your development team in Xcode
(Signing & Capabilities → Team) or pass
`DEVELOPMENT_TEAM=<TEAM_ID> CODE_SIGN_STYLE=Automatic` to `xcodebuild`.
The CI workflow produces **unsigned** artifacts only.

## moon

`moon run ios:build` regenerates the project and builds the unsigned `.app`.
The task is marked `runInCI: false` because it needs macOS + Xcode; the GitHub
Actions workflow (`.github/workflows/ios.yml`) is the CI entry point.
