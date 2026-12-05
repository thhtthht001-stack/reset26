<p align="center">
  <img align="center" src='https://user-images.githubusercontent.com/52459150/215339684-ce83a0c4-5838-4b5d-bb36-4c1e3d45efd2.png'>
</p>
<h1 align="center">ResSet16</h1>
<h3 align="center">Set screen resolution on iOS 15.0 - iOS 16.1.2 to anything you like!</h3>
<br>

Please ⭐️ the repo if you like the tool :) I make these tweaks for free and would highly appreciate if you star!

Download .ipa: https://github.com/sourcelocation/ResSet16/releases/latest

![Artboard](https://user-images.githubusercontent.com/52459150/215339122-dd398ab4-b650-4360-aa5c-2199dbf4e44c.png)

## Building with GitHub Actions

Push to `main`/`master`, open a pull request, or run the **Build unsigned IPA** workflow manually. It builds on a `macos-26` runner with Xcode 26, removes the code signature, pseudo-signs the binary with `ldid` using `ResSet16.entitlements`, and packs `ResSet16.ipa`.

Download the result from the workflow run page: **Artifacts → ResSet16-unsigned**. Pushing a `v*` tag also attaches the IPA to a GitHub release.

Local build on a Mac:

```bash
brew install ldid
bash ipabuild.sh
```

The produced IPA is unsigned (pseudo-signed with `ldid`). Install it with TrollStore or sign it with your own certificate before sideloading. Note that normal App Store/developer signing will not preserve the private entitlements from `ResSet16.entitlements`.
