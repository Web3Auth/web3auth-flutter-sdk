## 8.1.0

* Align with native **Auth/Dashboard `/v12`** and **Wallet Services `/v7`** (thin wrapper + Dart URL helpers).
  - Android floor: `web3auth-android-sdk` **11.1.1+** ([release](https://github.com/Web3Auth/web3auth-android-sdk/releases/tag/11.1.1) /
    [PR #127](https://github.com/Web3Auth/web3auth-android-sdk/pull/127); host bump in [PR #126](https://github.com/Web3Auth/web3auth-android-sdk/pull/126)).
  - iOS floor: Swift **13.1.1+** ([release](https://github.com/Web3Auth/web3auth-swift-sdk/releases/tag/13.1.1) /
    [PR #102](https://github.com/Web3Auth/web3auth-swift-sdk/pull/102); host bump in [PR #101](https://github.com/Web3Auth/web3auth-swift-sdk/pull/101)).
  - Dart `authServiceVersion` / `authDashboardVersion` → **`v12`**; `walletServicesVersion` → **`v7`**
    (TESTING hosts remain unversioned).
  - Email passwordless: remove `EmailFlowType` / caller `flow_type`; hardcode
    `flow_type: "code"` (Auth **v12.1+** — [Auth #423](https://github.com/Web3Auth/Auth/pull/423);
    natives **11.1.1** / **13.1.1**). Magic-link (`link`) is **no longer supported**.

## 8.0.2

* Pick up native **torus-utils one-key-flow** floors (thin wrapper only — no Dart API change).
  - Android floor: `web3auth-android-sdk` **11.0.3+** ([release](https://github.com/Web3Auth/web3auth-android-sdk/releases/tag/11.0.3) /
    [PR #125](https://github.com/Web3Auth/web3auth-android-sdk/pull/125)) — torus-utils-java bump.
  - iOS floor: Swift **13.0.2+** ([release](https://github.com/Web3Auth/web3auth-swift-sdk/releases/tag/13.0.2) /
    [PR #100](https://github.com/Web3Auth/web3auth-swift-sdk/pull/100)) — transitive
    `torus-utils-swift` **12.0.0** (fetch-node-details-swift remains **9.0.1**).

## 8.0.1

* Pick up native **custom JWT / SFA MFA** alignment (thin wrapper only — no Dart MFA routing).
  - Android floor: `web3auth-android-sdk` **11.0.2+** ([PR #124](https://github.com/Web3Auth/web3auth-android-sdk/pull/124)).
  - iOS floor: Swift **13.0.1+** ([release](https://github.com/Web3Auth/web3auth-swift-sdk/releases/tag/13.0.1) /
    [PR #98](https://github.com/Web3Auth/web3auth-swift-sdk/pull/98)) — Auth-first JWT/SFA MFA
    and scoped `KeychainHelper.clearAll` on logout (plugin SPM `from: "13.0.1"`).
* JWT `connectTo(LoginParams(idToken: …))` is **Auth-first** by default (Auth `/start` before
  Torus `retrieveShares`) so MFA works and `enableMFA` / `manageMFA` are allowed for JWT/SFA
  sessions (natives no longer early-reject SFA/idToken).
* Use `mfaLevel: MFALevel.NONE` only for known non-MFA silent local SFA; MFA-upgraded users
  must omit `mfaLevel` (Auth-first) with a fresh JWT.
* Example `sfaSignIn` documents Auth-first vs `MFALevel.NONE`.

## 8.0.0

* **Breaking:** Align with Auth SDK **v11** / Wallet Services **v6** / citadel session model
  (EMBED-400). Thin-wrapper update over native Android `11.0.0` and iOS `13.0.0`.
* URL helpers: auth/dashboard `v11`, wallet `v6` (TESTING hosts remain unversioned).
* Add `LoginParams.recordId` / `loginSource` (default `web3auth-flutter`).
* Add `Web3AuthOptions.citadelServerUrl`, `wsEmbedDappClientId`, `useAAWithExternalWallet`;
  `sessionTime` is now nullable (hydrated from project config when unset).
* Extend `WhiteLabelData` with `tncLink`, `privacyPolicy`.
* Extend `WalletServicesConfig` with `enableKeyExport`; serialize confirmation strategy
  with native names (`auto-approve`, `default`).
* **Breaking:** remove `MFALevel.DEFAULT` (Auth v11 only supports optional/mandatory/none).
* New MethodChannel APIs: `getAccessToken`, `getIdentityToken`, `refreshSession`,
  `getUserInfoAsync`. iOS `initialize` verifies an active citadel session.
* Android dep: `web3auth-android-sdk:11.0.0`. iOS: `Web3Auth` 13.0.0+ via SPM
  (no CocoaPods `Web3Auth` dependency in the plugin podspec).

## 7.0.1

* Add Swift Package Manager (SPM) support for iOS while keeping CocoaPods working
  (dual support). See [#109](https://github.com/Web3Auth/web3auth-flutter-sdk/pull/109).
* Move iOS sources into the SPM layout under `ios/web3auth_flutter/Sources/web3auth_flutter/`.
* Convert the iOS plugin to pure Swift (`Web3AuthFlutterPlugin`).
* Bump example iOS deployment target to 14.0.

## 7.0.0

* Version bump for Flutter SDK 7.x line.

## 0.0.1

* Initial release with same API surface of the Android and iOS SDK.

## 0.0.2

* Add support for latest Android and iOS SDK API.

## 1.0.0

* Fd 749 rebranding to web3auth.
* white label data added. 
* feat: fix pubspec according to pub recommendation.
* chore: fix for pub check.
* fix: android deps on mfalevel.

## 1.0.2

* New UI and builds on iOS.
* Update README.md.
* Add id_token to ExtraLoginOptions.

## 1.0.3

* JWT login fixes.

## 1.1.0

* Update app manifest.xml to work with android sdk.
* version bump.
* Web3auth swift sdk update to 5.0.0.
* Bump web3auth android sdk.

## 1.1.1

* Added Web3Auth instance initialization check.

## 1.1.2

* Bump Web3Auth android sdk version.

## 1.2.0

* Bump android versions.

## 1.3.0

* Update version and added community portal link.
* Update README.md.
* bump web3Auth android sdk.
* Bump Web3Auth android sdk version.
* Resolved issues in case of weak/no network.

## 2.0.0

* Bump web3Auth android sdk.
* Feat/android fixes.
* Corekit flag added

## 2.0.1

* Update readme.
* Bump android sdk

## 2.0.2

* Bump web3auth-android-sdk.

## 2.0.3

* Bump android sdk.

## 3.0.0

* Sapphire network and openlogin v5 changes added for android.

## 3.0.1

* Add support for latest Android and iOS SDK API.


## 0.0.2

* Bump android version
* Bug fixes

## 3.1.0

* feat: add sessionTime in mfaSettings.
* Bump web3auth android sdk.
* Update openlogin version.


## 3.1.1

* Update android and ios versions.

## 3.1.2

* Fix typo for appName.
* Fix: typos.

## 3.1.3

* Fix sessionTime issue of always being default.

## 3.1.4

* Update README.
* Fix Android issues.

## 3.1.5

* Update iOS SDK.

## 3.1.6

* Update duration in setResultUrl.

## 3.1.7

* Interface documentation.

## 4.0.0

* Feat/message signing.
* Remove setResultUrl method.
* Update README.
* Add TextField for Email Passwordless in Demo.

## 5.0.0

* Add setCustomTabsClosed Method to handle UserCancellation exception.
* Feat/config api updates.

## 5.0.1

* Code refactored for User cancellation during login.

## 5.0.2

* Align useLogoLoader default value with Android and iOS SDK.

## 5.0.3

* Android sdk updated.

## 5.0.4

* Feat: bump android sdk deps.
* Feat: update library dependencies and update flutter sdk version.

## 6.0.0

* Update code documentation.
* Feat: auth-services v9 changes and wallet-services v3 changes added.

## 6.0.1

* Update auth-service version to v9 and wallet-service to v3.

## 6.1.0

* Update README.
* Swift pnp dependency updated

## 6.1.1

* Update sessionTime documentation.
* Feat: update pnp android sdk deps.

## 6.1.2

* Bump swift sdk and pubspec.yaml.

## 6.2.0

* Add manageMFA functionality.



