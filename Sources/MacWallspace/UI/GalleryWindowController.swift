import Cocoa
import SwiftUI
import Combine

public final class GalleryWindowController: NSWindowController, ObservableObject {
    public static let shared = GalleryWindowController()
    
    @Published public var selectedTab: MainTab = .gallery
    
    private init() {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 880, height: 560),
            styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        window.center()
        window.title = "MaC Wallspace"
        window.titlebarAppearsTransparent = true
        window.titleVisibility = .hidden
        window.isReleasedWhenClosed = false
        
        super.init(window: window)
        window.contentView = NSHostingView(rootView: MainGalleryView(navigation: self))
    }
    
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func show(tab: MainTab? = nil) {
        if let tab = tab {
            self.selectedTab = tab
        }
        guard let window = self.window else { return }
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
}
