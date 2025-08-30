//
//  MenuBarIconCGWindowListCopyWindowInfoBoundsBugApp.swift
//  MenuBarIconCGWindowListCopyWindowInfoBoundsBug
//
//  Created by Guillaume Leclerc on 30/08/2025.
//

import SwiftUI

@main
struct MenuBarIconCGWindowListCopyWindowInfoBoundsBugApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
