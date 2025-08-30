import SwiftUI


class StatusBarController: NSObject, NSMenuDelegate {
    
    private var statusItem: NSStatusItem!
    
    override init() {
        super.init()
                
        setUpStatusItem()
        setUpStatusItemMenu()
    }
        
    
    private func setUpStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        statusItem.button?.image = NSImage(systemSymbolName: "ant", accessibilityDescription: "bug")
        statusItem.isVisible = true
    }
    
    private func setUpStatusItemMenu() {
        let menu = NSMenu()
        
        let quitMenuItem = menu.addItem(withTitle: "Quit", action: #selector(quit), keyEquivalent: "q")
        quitMenuItem.target = self

        menu.delegate = self
        statusItem.menu = menu
    }
    
    @objc private func quit() {
        NSApplication.shared.terminate(self)
    }
       
}
