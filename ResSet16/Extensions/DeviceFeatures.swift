//
//  Respring.swift
//  Appabetical
//
//  Created by exerhythm on 17.12.2022.
//

import SwiftUI

func xpc_crash(_ serviceName: String) {
    let buffer = UnsafeMutablePointer<CChar>.allocate(capacity: serviceName.utf8.count)
    defer { buffer.deallocate() }
    strcpy(buffer, serviceName)
    xpc_crasher(buffer)
}

extension Color {
    static var lightGray:Color {
        return Color(UIColor.init(hue: 0, saturation: 0, brightness: 0.7, alpha: 0.2))
    }
}

/// Shows an explanation instead of a misleading "no permission to save file" error.
/// Returns true when the current iOS version cannot use this tweak.
func showUnsupportedResolutionNoticeIfNeeded() -> Bool {
    let v = ProcessInfo.processInfo.operatingSystemVersion
    let unsupported = v.majorVersion >= 17
        || (v.majorVersion == 16 && v.minorVersion >= 2)
        || (v.majorVersion == 15 && v.minorVersion >= 7 && v.patchVersion >= 2)

    guard unsupported else { return false }

    if v.majorVersion >= 26 {
        UIApplication.shared.alert(
            title: "iOS 26 not supported",
            body: "Apple patched custom screen resolution in iOS 26. MacDirtyCow was fixed in iOS 16.2, and iOS 26 does not apply com.apple.iokit.IOMobileGraphicsFamily.plist any more, so this app cannot change the resolution.\n\nFor a similar effect use Settings → Display & Brightness → Display Zoom → More Space."
        )
    } else {
        UIApplication.shared.alert(
            title: "Not Supported",
            body: "This app works on iOS 15.0–16.1.2 only. On newer iOS versions the screen resolution tweak is patched."
        )
    }
    return true
}
