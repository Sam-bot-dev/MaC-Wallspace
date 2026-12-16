import Foundation
import Combine
import AVFoundation
import Cocoa
import ImageIO

public enum WallpaperPackOption: String {
    case all = "all"
    case liveOnly = "liveOnly"
}

public final class WallpaperStore: ObservableObject {
    public static let shared = WallpaperStore()
    private static let thumbnailCache = NSCache<NSString, NSImage>()
    
    public static var appSupportDirectory: URL {
        let paths = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        let dir = paths[0].appendingPathComponent("MacWallspace", isDirectory: true)
        if !FileManager.default.fileExists(atPath: dir.path) {
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        return dir
    }
    
    public static var wallpapersDirectory: URL {
        let dir = appSupportDirectory.appendingPathComponent("Wallpapers", isDirectory: true)
        if !FileManager.default.fileExists(atPath: dir.path) {
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        return dir
    }
    
    public static var thumbnailsDirectory: URL {
        let dir = appSupportDirectory.appendingPathComponent("Thumbnails", isDirectory: true)
        if !FileManager.default.fileExists(atPath: dir.path) {
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        return dir
    }
    
    public static var bundledWallpapersDirectory: URL? {
        if let bundleWallpapers = Bundle.main.resourceURL?.appendingPathComponent("Wallpapers", isDirectory: true),
           FileManager.default.fileExists(atPath: bundleWallpapers.path) {
            return bundleWallpapers
        }
        let devWallpapers = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
            .appendingPathComponent("Resources/Wallpapers", isDirectory: true)
        if FileManager.default.fileExists(atPath: devWallpapers.path) {
            return devWallpapers
        }
        return nil
    }
    
    public static func bundledMediaURL(for item: WallpaperItem) -> URL? {
        guard let dir = bundledWallpapersDirectory else { return nil }
        let cleanUrl = item.videoUrl.split(separator: "?").first.map(String.init) ?? item.videoUrl
        let ext = (cleanUrl as NSString).pathExtension
        if !ext.isEmpty {
            let candidate = dir.appendingPathComponent("\(item.id.uuidString).\(ext)")
            if FileManager.default.fileExists(atPath: candidate.path) {
                return candidate
            }
            let lowerCandidate = dir.appendingPathComponent("\(item.id.uuidString.lowercased()).\(ext)")
            if FileManager.default.fileExists(atPath: lowerCandidate.path) {
                return lowerCandidate
            }
        }
        if let localName = item.localFileName, !localName.isEmpty {
            let candidate = dir.appendingPathComponent(localName)
            if FileManager.default.fileExists(atPath: candidate.path) {
                return candidate
            }
        }
        return nil
    }
    
    public static func isValidMediaFile(at url: URL) -> Bool {
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDir), !isDir.boolValue else {
            return false
        }
        let size = (try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? Int64) ?? 0
        guard size >= 256 else { return false }
        
        let ext = url.pathExtension.lowercased()
        let imageExtensions = ["jpg", "jpeg", "png", "heic", "webp", "bmp", "tiff", "gif"]
        if imageExtensions.contains(ext) {
            guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else { return false }
            return CGImageSourceGetCount(source) > 0
        } else {
            let asset = AVURLAsset(url: url)
            return !asset.tracks(withMediaType: .video).isEmpty
        }
    }

    private var catalogFileURL: URL {
        return Self.appSupportDirectory.appendingPathComponent("catalog.json")
    }
    
    @Published public var wallpapers: [WallpaperItem] = []
    @Published public var activeWallpaper: WallpaperItem?
    
    private init() {
        loadCatalog()
        bootstrapDefaultWallpapers()
        cleanInvalidLocalFiles()
        restoreActiveWallpaper()
    }
    
    private static var resilientDecoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .custom { d in
            let container = try d.singleValueContainer()
            if let doubleVal = try? container.decode(Double.self) {
                return Date(timeIntervalSinceReferenceDate: doubleVal)
            }
            if let strVal = try? container.decode(String.self) {
                let iso = ISO8601DateFormatter()
                if let date = iso.date(from: strVal) {
                    return date
                }
            }
            return Date()
        }
        return decoder
    }
    
    public func loadCatalog() {
        guard FileManager.default.fileExists(atPath: catalogFileURL.path),
              let data = try? Data(contentsOf: catalogFileURL),
              let items = try? Self.resilientDecoder.decode([WallpaperItem].self, from: data) else {
            return
        }
        self.wallpapers = items
    }
    
    public func saveCatalog() {
        if let data = try? JSONEncoder().encode(wallpapers) {
            try? data.write(to: catalogFileURL)
        }
    }
    
    public func bootstrapDefaultWallpapers() {
        let curated = CuratedCatalog.items
        var currentItems = self.wallpapers
        
        for item in curated {
            if let existingIndex = currentItems.firstIndex(where: { $0.id == item.id }) {
                if !currentItems[existingIndex].isCustom {
                    var updated = item
                    updated.localFileName = currentItems[existingIndex].localFileName
                    currentItems[existingIndex] = updated
                }
            } else {
                currentItems.append(item)
            }
        }
        
        self.wallpapers = currentItems
        saveCatalog()
    }
    
    /// Removes corrupted/404/403 local files and clears stale references so broken items never appear installed
    public func cleanInvalidLocalFiles() {
        var changed = false
        for i in wallpapers.indices {
            if let localName = wallpapers[i].localFileName, !localName.isEmpty {
                let candidate = Self.wallpapersDirectory.appendingPathComponent(localName)
                if !Self.isValidMediaFile(at: candidate) {
                    try? FileManager.default.removeItem(at: candidate)
                    wallpapers[i].localFileName = nil
                    changed = true
                }
            }
        }
        if changed {
            saveCatalog()
        }
    }
    
    public func restoreActiveWallpaper() {
        if let savedId = AppSettings.shared.currentWallpaperId,
           let uuid = UUID(uuidString: savedId),
           let found = wallpapers.first(where: { $0.id == uuid && $0.isDownloaded }),
           let url = found.localFileURL,
           Self.isValidMediaFile(at: url) {
            self.activeWallpaper = found
        } else {
            self.activeWallpaper = nil
        }
    }
    
    public func resetToDefault() {
        let defaultId = UUID(uuidString: "00000000-0000-0000-0000-000000000003")!
        if let defaultItem = wallpapers.first(where: { $0.id == defaultId && $0.isDownloaded }) {
            setActiveWallpaper(defaultItem)
        } else if let first = wallpapers.first(where: { $0.isDownloaded }) {
            setActiveWallpaper(first)
        } else {
            NotificationCenter.default.post(name: .macWallspaceDidChangeWallpaper, object: nil)
        }
    }
    
    public func setActiveWallpaper(_ item: WallpaperItem) {
        guard item.isDownloaded, let url = item.localFileURL, Self.isValidMediaFile(at: url) else {
            print("⚠️ WallpaperStore: Refusing to apply invalid or missing wallpaper '\(item.title)'")
            return
        }
        self.activeWallpaper = item
        AppSettings.shared.currentWallpaperId = item.id.uuidString
        AppSettings.shared.isPausedByUser = false
        NotificationCenter.default.post(name: .macWallspaceDidChangeWallpaper, object: item)
    }
    
    // MARK: - Bundled Pack & Thumbnail Helpers
    
    public func packItems(for option: WallpaperPackOption) -> [WallpaperItem] {
        let catalogItems = wallpapers.filter { !$0.isCustom }
        switch option {
        case .all:
            return catalogItems
        case .liveOnly:
            return catalogItems.filter { $0.isLiveWallpaper }
        }
    }
    
    public func estimatedPackSizeMB(for option: WallpaperPackOption) -> Double {
        let items = packItems(for: option)
        var totalMB = 0.0
        for item in items {
            if let bundledURL = Self.bundledMediaURL(for: item),
               let bytes = try? FileManager.default.attributesOfItem(atPath: bundledURL.path)[.size] as? Int64 {
                totalMB += Double(bytes) / (1024.0 * 1024.0)
            } else {
                totalMB += item.fileSizeMB
            }
        }
        return totalMB
    }
    
    public func installFromBundleIfAvailable(_ item: WallpaperItem, autoApply: Bool = true) -> Bool {
        guard let bundledURL = Self.bundledMediaURL(for: item) else { return false }
        let ext = bundledURL.pathExtension.isEmpty ? "mp4" : bundledURL.pathExtension
        let targetFileName = "\(item.id.uuidString).\(ext)"
        let destinationURL = Self.wallpapersDirectory.appendingPathComponent(targetFileName)
        
        do {
            if !FileManager.default.fileExists(atPath: destinationURL.path) || !Self.isValidMediaFile(at: destinationURL) {
                try? FileManager.default.removeItem(at: destinationURL)
                try FileManager.default.copyItem(at: bundledURL, to: destinationURL)
            }
            let thumbURL = Self.thumbnailsDirectory.appendingPathComponent("\(item.id.uuidString).jpg")
            if !FileManager.default.fileExists(atPath: thumbURL.path) {
                Self.generateThumbnail(for: destinationURL, destination: thumbURL)
            }
            if let index = wallpapers.firstIndex(where: { $0.id == item.id }) {
                wallpapers[index].localFileName = targetFileName
                saveCatalog()
                let updated = wallpapers[index]
                PlaylistManager.shared.registerNewlyAddedWallpaper(id: updated.id)
                if autoApply {
                    setActiveWallpaper(updated)
                }
            }
            return true
        } catch {
            print("⚠️ WallpaperStore: Failed to install bundled wallpaper \(item.title): \(error)")
            return false
        }
    }
    
    public func installBundledPack(
        _ option: WallpaperPackOption,
        progress: @escaping (Double, String) -> Void,
        completion: @escaping () -> Void
    ) {
        let itemsToInstall = packItems(for: option)
        let total = max(1, itemsToInstall.count)
        
        DispatchQueue.global(qos: .userInitiated).async {
            var installedMap: [UUID: String] = [:]
            var installedIds: [UUID] = []
            
            for (idx, item) in itemsToInstall.enumerated() {
                DispatchQueue.main.async {
                    progress(Double(idx) / Double(total), "Installing \(item.title)...")
                }
                
                if let bundledURL = Self.bundledMediaURL(for: item) {
                    let ext = bundledURL.pathExtension.isEmpty ? "mp4" : bundledURL.pathExtension
                    let targetFileName = "\(item.id.uuidString).\(ext)"
                    let destinationURL = Self.wallpapersDirectory.appendingPathComponent(targetFileName)
                    
                    if !FileManager.default.fileExists(atPath: destinationURL.path) || (try? FileManager.default.attributesOfItem(atPath: destinationURL.path)[.size] as? Int64) ?? 0 < 256 {
                        try? FileManager.default.removeItem(at: destinationURL)
                        try? FileManager.default.copyItem(at: bundledURL, to: destinationURL)
                    }
                    
                    let destSize = (try? FileManager.default.attributesOfItem(atPath: destinationURL.path)[.size] as? Int64) ?? 0
                    if destSize >= 256 {
                        let thumbURL = Self.thumbnailsDirectory.appendingPathComponent("\(item.id.uuidString).jpg")
                        if Self.resolveLocalThumbnailURL(for: item) == nil && !FileManager.default.fileExists(atPath: thumbURL.path) {
                            Self.generateThumbnail(for: destinationURL, destination: thumbURL)
                        }
                        installedMap[item.id] = targetFileName
                        installedIds.append(item.id)
                    }
                } else if item.isDownloaded {
                    if let localName = item.localFileName {
                        installedMap[item.id] = localName
                    }
                    installedIds.append(item.id)
                }
            }
            
            DispatchQueue.main.async {
                for i in self.wallpapers.indices {
                    if let fileName = installedMap[self.wallpapers[i].id] {
                        self.wallpapers[i].localFileName = fileName
                    }
                }
                self.saveCatalog()
                PlaylistManager.shared.registerInstalledWallpapers(installedIds)
                
                AppSettings.shared.preferredWallpaperPack = option.rawValue
                AppSettings.shared.hasCompletedOnboarding = true
                if option == .liveOnly {
                    AppSettings.shared.selectedCategory = "Animated (Live)"
                } else {
                    AppSettings.shared.selectedCategory = "All"
                }
                
                progress(1.0, "Ready!")
                completion()
            }
        }
    }
    
    public static func cachedThumbnail(for item: WallpaperItem) -> NSImage? {
        return thumbnailCache.object(forKey: item.id.uuidString as NSString)
    }
    
    public static func resolveLocalThumbnailURL(for item: WallpaperItem) -> URL? {
        let byId = thumbnailsDirectory.appendingPathComponent("\(item.id.uuidString).jpg")
        if FileManager.default.fileExists(atPath: byId.path) {
            return byId
        }
        
        guard let path = item.thumbnailUrl, !path.isEmpty, !path.hasPrefix("http") else {
            return nil
        }
        
        if path.hasPrefix("/") && FileManager.default.fileExists(atPath: path) {
            return URL(fileURLWithPath: path)
        }
        
        if let bundleURL = Bundle.main.resourceURL {
            let inPreviews = bundleURL.appendingPathComponent("previews/\(path)")
            if FileManager.default.fileExists(atPath: inPreviews.path) {
                return inPreviews
            }
            let direct = bundleURL.appendingPathComponent(path)
            if FileManager.default.fileExists(atPath: direct.path) {
                return direct
            }
        }
        
        let inThumbnails = thumbnailsDirectory.appendingPathComponent(path)
        if FileManager.default.fileExists(atPath: inThumbnails.path) {
            return inThumbnails
        }
        
        let devPreview = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
            .appendingPathComponent("docs/previews/\(path)")
        if FileManager.default.fileExists(atPath: devPreview.path) {
            return devPreview
        }
        
        return nil
    }
    
    public static func loadThumbnail(for item: WallpaperItem, completion: @escaping (NSImage?) -> Void) {
        let cacheKey = item.id.uuidString as NSString
        if let cached = thumbnailCache.object(forKey: cacheKey) {
            completion(cached)
            return
        }
        
        DispatchQueue.global(qos: .utility).async {
            if let localURL = resolveLocalThumbnailURL(for: item),
               let img = NSImage(contentsOf: localURL) {
                thumbnailCache.setObject(img, forKey: cacheKey)
                DispatchQueue.main.async {
                    completion(img)
                }
                return
            }
            
            // Generate thumbnail locally if media file is installed or bundled
            if let mediaURL = item.localFileURL ?? bundledMediaURL(for: item), isValidMediaFile(at: mediaURL) {
                let dest = thumbnailsDirectory.appendingPathComponent("\(item.id.uuidString).jpg")
                generateThumbnail(for: mediaURL, destination: dest)
                if let img = NSImage(contentsOf: dest) {
                    thumbnailCache.setObject(img, forKey: cacheKey)
                    DispatchQueue.main.async {
                        completion(img)
                    }
                    return
                }
            }
            
            // Fallback remote thumbnail URL
            let candidateURL: String? = {
                if let t = item.thumbnailUrl, t.hasPrefix("http") { return t }
                let v = item.videoUrl
                let ext = (URL(string: v)?.pathExtension ?? "").lowercased()
                if ["jpg", "jpeg", "png", "webp"].contains(ext) && v.hasPrefix("http") {
                    return v
                }
                return nil
            }()
            
            guard let urlStr = candidateURL, let url = URL(string: urlStr) else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            
            URLSession.shared.dataTask(with: url) { data, response, _ in
                if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
                    DispatchQueue.main.async { completion(nil) }
                    return
                }
                guard let data = data, let img = NSImage(data: data) else {
                    DispatchQueue.main.async { completion(nil) }
                    return
                }
                let cachedFile = thumbnailsDirectory.appendingPathComponent("\(item.id.uuidString).jpg")
                if let tiff = img.tiffRepresentation,
                   let rep = NSBitmapImageRep(data: tiff),
                   let jpeg = rep.representation(using: .jpeg, properties: [:]) {
                    try? jpeg.write(to: cachedFile)
                }
                thumbnailCache.setObject(img, forKey: cacheKey)
                DispatchQueue.main.async {
                    completion(img)
                }
            }.resume()
        }
    }
    
    public static func generateThumbnail(for mediaURL: URL, destination: URL) {
        let ext = mediaURL.pathExtension.lowercased()
        let imageExtensions = ["jpg", "jpeg", "png", "heic", "webp", "bmp", "tiff", "gif"]
        
        if imageExtensions.contains(ext) {
            // Photo or GIF first frame thumbnail
            if let image = NSImage(contentsOf: mediaURL),
               let tiff = image.tiffRepresentation,
               let rep = NSBitmapImageRep(data: tiff),
               let jpeg = rep.representation(using: .jpeg, properties: [:]) {
                try? jpeg.write(to: destination)
            }
        } else {
            // Video frame thumbnail
            let asset = AVURLAsset(url: mediaURL)
            let generator = AVAssetImageGenerator(asset: asset)
            generator.appliesPreferredTrackTransform = true
            generator.maximumSize = CGSize(width: 640, height: 360)
            
            let time = CMTime(seconds: 0.5, preferredTimescale: 600)
            if let cgImage = try? generator.copyCGImage(at: time, actualTime: nil) {
                let bitmapRep = NSBitmapImageRep(cgImage: cgImage)
                if let jpegData = bitmapRep.representation(using: .jpeg, properties: [:]) {
                    try? jpegData.write(to: destination)
                }
            }
        }
    }
    
    public func importCustomMedia(from sourceURL: URL, title: String? = nil) -> WallpaperItem? {
        let filename = sourceURL.lastPathComponent
        let ext = sourceURL.pathExtension.lowercased()
        let imageExtensions = ["jpg", "jpeg", "png", "heic", "webp", "bmp", "tiff"]
        let isGif = (ext == "gif")
        let isImage = imageExtensions.contains(ext) || isGif
        
        let itemId = UUID()
        let targetFileName = "\(itemId.uuidString)_\(filename)"
        let targetURL = Self.wallpapersDirectory.appendingPathComponent(targetFileName)
        
        do {
            if FileManager.default.fileExists(atPath: targetURL.path) {
                try FileManager.default.removeItem(at: targetURL)
            }
            try FileManager.default.copyItem(at: sourceURL, to: targetURL)
            
            let fileSize = (try? FileManager.default.attributesOfItem(atPath: targetURL.path)[.size] as? Double) ?? 0.0
            let fileSizeMB = fileSize / (1024 * 1024)
            
            let thumbFileName = "\(itemId.uuidString).jpg"
            let thumbURL = Self.thumbnailsDirectory.appendingPathComponent(thumbFileName)
            Self.generateThumbnail(for: targetURL, destination: thumbURL)
            
            var detectedRes = isGif ? "GIF (Animated Loop)" : (isImage ? "Photo (Retina)" : "Video (Custom)")
            let category = isGif ? "Animated (Live)" : (isImage ? "Photos" : "Custom")
            
            if isImage {
                if let image = NSImage(contentsOf: targetURL) {
                    let w = Int(image.size.width)
                    let h = Int(image.size.height)
                    detectedRes = isGif ? "\(w) × \(h) (GIF Loop)" : "\(w) × \(h)"
                }
            } else {
                let asset = AVURLAsset(url: targetURL)
                if let track = asset.tracks(withMediaType: .video).first {
                    let size = track.naturalSize.applying(track.preferredTransform)
                    let w = Int(abs(size.width))
                    let h = Int(abs(size.height))
                    detectedRes = "\(w) × \(h)"
                }
            }
            
            let item = WallpaperItem(
                id: itemId,
                title: title ?? sourceURL.deletingPathExtension().lastPathComponent,
                category: category,
                resolution: detectedRes,
                fileSizeMB: round(fileSizeMB * 10) / 10,
                thumbnailUrl: thumbURL.path,
                videoUrl: targetURL.absoluteString,
                localFileName: targetFileName,
                isCustom: true,
                dateAdded: Date(),
                author: (isImage && !isGif) ? "My Photo Wallpaper" : "My Live Wallpaper"
            )
            
            wallpapers.insert(item, at: 0)
            saveCatalog()
            
            // Automatically add newly imported live wallpaper to user's playlist
            PlaylistManager.shared.registerNewlyAddedWallpaper(id: item.id)
            
            // Immediately activate on desktop
            setActiveWallpaper(item)
            return item
        } catch {
            print("Failed to import custom media: \(error)")
            return nil
        }
    }
    
    public func importCustomVideo(from sourceURL: URL, title: String? = nil) -> WallpaperItem? {
        return importCustomMedia(from: sourceURL, title: title)
    }
    
    public func deleteWallpaper(_ item: WallpaperItem) {
        if let localURL = item.localFileURL {
            try? FileManager.default.removeItem(at: localURL)
        }
        if let thumbPath = item.thumbnailUrl, FileManager.default.fileExists(atPath: thumbPath) {
            try? FileManager.default.removeItem(atPath: thumbPath)
        }
        
        if item.isCustom {
            wallpapers.removeAll(where: { $0.id == item.id })
        } else {
            if let index = wallpapers.firstIndex(where: { $0.id == item.id }) {
                wallpapers[index].localFileName = nil
            }
        }
        saveCatalog()
        
        if activeWallpaper?.id == item.id {
            activeWallpaper = nil
            AppSettings.shared.currentWallpaperId = nil
            resetToDefault()
            if activeWallpaper == nil {
                NotificationCenter.default.post(name: .macWallspaceDidChangeWallpaper, object: nil)
            }
        }
    }
}

public extension Notification.Name {
    static let macWallspaceDidChangeWallpaper = Notification.Name("macWallspaceDidChangeWallpaper")
    static let macWallspaceTogglePlayback = Notification.Name("macWallspaceTogglePlayback")
}
