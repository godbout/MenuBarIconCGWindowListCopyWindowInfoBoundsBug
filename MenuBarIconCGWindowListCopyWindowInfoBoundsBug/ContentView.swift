//
//  ContentView.swift
//  MenuBarIconCGWindowListCopyWindowInfoBoundsBug
//
//  Created by Guillaume Leclerc on 30/08/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Button("print CGWindowListCopyWindowInfo Layer 25 in debug") {
                guard let tooManyWindows = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) else { return }
                let menuBarIcons = (tooManyWindows as NSArray).filtered(using: NSPredicate(format: "kCGWindowLayer == 25"))
                print(menuBarIcons)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
