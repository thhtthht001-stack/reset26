# PubgStretch

Rootless tweak for Dopamine/ElleKit that changes the screen size PUBG Mobile sees.
Instead of writing `com.apple.iokit.IOMobileGraphicsFamily.plist` (patched in iOS 26), it hooks `UIScreen` inside the game process and returns a custom `bounds`, `applicationFrame`, `nativeBounds` and `scale`.

**Requirements:** iPhone XS / XR / 11 on iOS 26.0 or 26.0.1 with Dopamine 3.x jailbreak.

## Install

1. Jailbreak with Dopamine (see https://ellekit.space/dopamine/, guide "No TrollStore").
2. Install the built `.deb` in Sileo or Zebra.
3. Restart PUBG Mobile.

## Configure

Edit `/var/jb/Library/Preferences/com.sourceloc.pubgstretch.plist`:

- `width` / `height` — logical points. Default `540 x 1080` (18:9).
- `scale` — render scale. Default `3`, so the render target is `1620 x 3240`.
  Lower it to `2` for `1080 x 2160` if the game is too slow.

Example — iPhone XS native-like resolution with a wider aspect:

```
width = 540
height = 1080
scale = 2
```

Restart PUBG Mobile after changing the file.

## Build

GitHub Actions workflow **Build PUBG stretch tweak (.deb)** builds a rootless package on `macos-26` and uploads `PubgStretch-deb`.

## Warning

Changing a game's screen geometry can be detected by anti-cheat and may result in a ban. Use a secondary account first. This is experimental and untested on device.
