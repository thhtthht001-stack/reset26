<p align="center">
  <img align="center" src='https://user-images.githubusercontent.com/52459150/215339684-ce83a0c4-5838-4b5d-bb36-4c1e3d45efd2.png'>
</p>
<h1 align="center">ResSet16</h1>
<h3 align="center">Set screen resolution on iOS 15.0 - 26.x to anything you like!</h3>
<br>

**Requirements**

- **iOS 15.0 – 15.7.1 / 16.0 – 16.1.2:** works out of the box via the MacDirtyCOW exploit (CVE-2022-46689).
- **iOS 16.2 and newer (including 26.x):** Apple patched that exploit, so the app must be installed with root privileges (jailbreak). A normal sideloaded installation can open the app but cannot apply a resolution change.
- **iOS 14.x:** install with TrollStore.

Force reboot to revert changes.
<br>

Please ⭐️ the repo if you like the tool :) I make these tweaks for free and would highly appreciate if you star!

Download .ipa: https://github.com/sourcelocation/ResSet16/releases/latest

![Artboard](https://user-images.githubusercontent.com/52459150/215339122-dd398ab4-b650-4360-aa5c-2199dbf4e44c.png)

## Build with GitHub Actions

`.github/workflows/build-ios.yml` builds the app on a `macos-26` runner (Xcode 26.6, iOS 26.5 SDK), re-signs it with `ldid` using `ResSet16.entitlements`, and uploads `ResSet16.ipa` as an artifact.

The workflow runs on pushes to `main`/`master`, on pull requests, on `v*` tags (the IPA is attached to a generated GitHub Release), and manually via **Run workflow** where you can choose `Debug` or `Release`.

Local build on a Mac: `./ipabuild.sh` (set `CONFIGURATION=Release` if needed). Both require `ldid` (`brew install ldid`).

