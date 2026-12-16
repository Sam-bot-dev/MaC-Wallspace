import Cocoa
import Combine

public final class FullscreenDetector: ObservableObject {
    public static let shared = FullscreenDetector()
    
    private var timer: Timer?
    @Published public private(set) var isFullscreenActive: Bool = false
    private var isStarted: Bool = false
    
    private init() {}
    
    public func start() {
        guard !isStarted else { return }
        isStarted = true
        setupObservers()
        startMonitoring()
    }
    
    private func setupObservers() {
        let ws = NSWorkspace.shared.notificationCenter
        ws.addObserver(self, selector: #selector(handleAppOrSpaceChange), name: NSWorkspace.didActivateApplicationNotification, object: nil)
        ws.addObserver(self, selector: #selector(handleAppOrSpaceChange), name: NSWorkspace.activeSpaceDidChangeNotification, object: nil)
    }
    
    @objc private func handleAppOrSpaceChange() {
        DispatchQueue.global(qos: .utility).async { [weak self] in
            self?.checkFullscreenState()
        }
    }
    
    public func startMonitoring() {
        // Run check every 4 seconds on background thread to keep main runloop completely unblocked
        timer = Timer.scheduledTimer(withTimeInterval: 4.0, repeats: true) { [weak self] _ in
            DispatchQueue.global(qos: .utility).async {
                self?.checkFullscreenState()
            }
        }
    }
    
    private func checkFullscreenState() {
        guard AppSettings.shared.pauseOnFullscreen else {
            if isFullscreenActive {
                DispatchQueue.main.async { [weak self] in
                    self?.isFullscreenActive = false
                    PowerGovernor.shared.evaluatePowerState()
                }
            }
            return
        }
        
        let isFrontmostFullscreen = detectIfFrontmostAppIsFullscreen()
        
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if isFrontmostFullscreen && !self.isFullscreenActive {
                self.isFullscreenActive = true
                DesktopWindowManager.shared.pauseAll()
            } else if !isFrontmostFullscreen && self.isFullscreenActive {
                self.isFullscreenActive = false
                if !AppSettings.shared.isPausedByUser {
                    PowerGovernor.shared.evaluatePowerState()
                }
            }
        }
    }
    
    private func detectIfFrontmostAppIsFullscreen() -> Bool {
        guard let frontApp = NSWorkspace.shared.frontmostApplication else { return false }
        
        // If Finder is frontmost, user is on desktop
        if frontApp.bundleIdentifier == "com.apple.finder" {
            return false
        }
        
        let screens = NSScreen.screens
        guard !screens.isEmpty, let primaryHeight = screens.first?.frame.height else { return false }
        
        guard let windowList = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] else {
            return false
        }
        
        for info in windowList {
            guard let pid = info[kCGWindowOwnerPID as String] as? pid_t, pid == frontApp.processIdentifier,
                  let layer = info[kCGWindowLayer as String] as? Int, layer == 0,
                  let boundsDict = info[kCGWindowBounds as String] as? [String: CGFloat],
                  let x = boundsDict["X"],
                  let y = boundsDict["Y"],
                  let width = boundsDict["Width"],
                  let height = boundsDict["Height"],
                  width > 100, height > 100 else {
                continue
            }
            
            // Convert CGWindowBounds (top-left origin on primary screen) to AppKit coordinates (bottom-left origin)
            let appKitY = primaryHeight - y - height
            let windowRect = NSRect(x: x, y: appKitY, width: width, height: height)
            
            // Find the screen with the largest intersection with this window
            let matchedScreen = screens.max(by: { a, b in
                let areaA = a.frame.intersection(windowRect)
                let areaB = b.frame.intersection(windowRect)
                return (areaA.width * areaA.height) < (areaB.width * areaB.height)
            })
            
            if let screen = matchedScreen, !screen.frame.intersection(windowRect).isNull {
                let screenBounds = screen.frame
                if width >= screenBounds.width && height >= screenBounds.height - 25 {
                    return true
                }
            }
        }
        
        return false
    }
}
