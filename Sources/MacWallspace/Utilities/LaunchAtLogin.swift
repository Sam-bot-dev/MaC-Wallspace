import Foundation
import ServiceManagement

public final class LaunchAtLogin {
    private static let bundleId = "com.sammy.macwallspace"
    
    private static var launchAgentPlistURL: URL {
        let library = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask)[0]
        let launchAgents = library.appendingPathComponent("LaunchAgents", isDirectory: true)
        if !FileManager.default.fileExists(atPath: launchAgents.path) {
            try? FileManager.default.createDirectory(at: launchAgents, withIntermediateDirectories: true)
        }
        return launchAgents.appendingPathComponent("\(bundleId).plist")
    }
    
    public static var isEnabled: Bool {
        return FileManager.default.fileExists(atPath: launchAgentPlistURL.path)
    }
    
    public static func setEnabled(_ enabled: Bool) {
        if enabled {
            installLaunchAgent()
        } else {
            removeLaunchAgent()
        }
    }
    
    private static func resolvedExecutablePath() -> String? {
        if Bundle.main.bundleURL.pathExtension.lowercased() == "app" {
            let bundleExec = Bundle.main.executablePath ?? Bundle.main.bundleURL.appendingPathComponent("Contents/MacOS/MacWallspace").path
            if FileManager.default.isExecutableFile(atPath: bundleExec) {
                return bundleExec
            }
        }
        if let execPath = Bundle.main.executablePath, FileManager.default.isExecutableFile(atPath: execPath) {
            return execPath
        }
        if let arg0 = CommandLine.arguments.first, !arg0.isEmpty {
            let resolved = URL(fileURLWithPath: arg0).standardizedFileURL.path
            if FileManager.default.isExecutableFile(atPath: resolved) {
                return resolved
            }
        }
        return nil
    }

    private static func installLaunchAgent() {
        guard let executablePath = resolvedExecutablePath() else {
            print("⚠️ LaunchAtLogin: Could not locate valid executable path for LaunchAgent.")
            return
        }
        
        let plistDict: [String: Any] = [
            "Label": bundleId,
            "ProgramArguments": [executablePath],
            "RunAtLoad": true,
            "ProcessType": "Interactive"
        ]
        
        if let data = try? PropertyListSerialization.data(fromPropertyList: plistDict, format: .xml, options: 0) {
            try? data.write(to: launchAgentPlistURL)
        }
    }
    
    private static func removeLaunchAgent() {
        try? FileManager.default.removeItem(at: launchAgentPlistURL)
    }
}
