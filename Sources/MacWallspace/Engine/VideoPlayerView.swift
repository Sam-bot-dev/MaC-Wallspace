import Cocoa
import AVFoundation
import ImageIO
import QuartzCore

public final class VideoPlayerView: NSView {
    private let contentLayer = CALayer()
    private var playerLayer: AVPlayerLayer?
    private var player: AVQueuePlayer?
    private var playerLooper: AVPlayerLooper?
    
    private var currentURL: URL?
    private var activeTargetFramerate: Int = AppSettings.shared.targetFramerate
    private var isPlaying: Bool = false
    private var isStaticImage: Bool = false
    private var isGIF: Bool = false
    
    public override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        setupLayer()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupLayer()
    }
    
    private func setupLayer() {
        wantsLayer = true
        layer?.backgroundColor = NSColor.black.cgColor
        layer?.drawsAsynchronously = true
        
        contentLayer.frame = bounds
        contentLayer.contentsGravity = (AppSettings.shared.scaleMode == "aspectFit") ? .resizeAspect : .resizeAspectFill
        contentLayer.autoresizingMask = [.layerWidthSizable, .layerHeightSizable]
        contentLayer.actions = [
            "bounds": NSNull(),
            "position": NSNull(),
            "sublayers": NSNull()
        ]
        
        layer?.addSublayer(contentLayer)
    }
    
    public override func layout() {
        super.layout()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        contentLayer.frame = bounds
        playerLayer?.frame = bounds
        CATransaction.commit()
    }
    
    private var currentContentsGravity: CALayerContentsGravity {
        (AppSettings.shared.scaleMode == "aspectFit") ? .resizeAspect : .resizeAspectFill
    }
    
    private var currentVideoGravity: AVLayerVideoGravity {
        (AppSettings.shared.scaleMode == "aspectFit") ? .resizeAspect : .resizeAspectFill
    }

    public func loadMedia(url: URL, forceReload: Bool = false) {
        let targetFps = AppSettings.shared.targetFramerate
        // If already playing this URL with same framerate, update scaling gravity and resume
        if !forceReload && currentURL == url && (contentLayer.contents != nil || player != nil) {
            if isStaticImage || isGIF || activeTargetFramerate == targetFps {
                CATransaction.begin()
                CATransaction.setDisableActions(true)
                contentLayer.contentsGravity = currentContentsGravity
                playerLayer?.videoGravity = currentVideoGravity
                CATransaction.commit()
                resume()
                return
            }
        }
        
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDir), !isDir.boolValue else {
            print("⚠️ VideoPlayerView: Invalid media path or is directory: \(url.path)")
            return
        }
        
        cleanup()
        self.currentURL = url
        
        let ext = url.pathExtension.lowercased()
        let imageExtensions = ["jpg", "jpeg", "png", "heic", "webp", "bmp", "tiff"]
        
        if ext == "gif" {
            // Animated GIF Mode (CoreAnimation Hardware Looping, 0% CPU)
            loadGIF(url: url)
        } else if imageExtensions.contains(ext) {
            // Static Photo Wallpaper Mode (0.0% CPU)
            loadPhoto(url: url)
        } else {
            // Live Video Wallpaper Mode (Hardware-Accelerated)
            loadVideo(url: url)
        }
    }
    
    private func loadGIF(url: URL) {
        self.isStaticImage = false
        self.isGIF = true
        contentLayer.removeAnimation(forKey: "gifAnimation")
        contentLayer.speed = 1.0
        contentLayer.timeOffset = 0.0
        
        guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else {
            loadPhoto(url: url)
            return
        }
        
        let count = CGImageSourceGetCount(source)
        if count <= 1 {
            loadPhoto(url: url)
            return
        }
        
        let thumbOptions: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceThumbnailMaxPixelSize: 1920,
            kCGImageSourceCreateThumbnailWithTransform: true
        ]
        
        var images: [CGImage] = []
        var durations: [Double] = []
        var totalDuration: Double = 0.0
        
        for i in 0..<count {
            if let cg = CGImageSourceCreateThumbnailAtIndex(source, i, thumbOptions as CFDictionary) ?? CGImageSourceCreateImageAtIndex(source, i, nil) {
                images.append(cg)
                
                var frameDuration = 0.1
                if let props = CGImageSourceCopyPropertiesAtIndex(source, i, nil) as? [String: Any],
                   let gifProps = props[kCGImagePropertyGIFDictionary as String] as? [String: Any] {
                    if let delay = gifProps[kCGImagePropertyGIFUnclampedDelayTime as String] as? Double, delay > 0.01 {
                        frameDuration = delay
                    } else if let delay = gifProps[kCGImagePropertyGIFDelayTime as String] as? Double, delay > 0.01 {
                        frameDuration = delay
                    }
                }
                durations.append(frameDuration)
                totalDuration += frameDuration
            }
        }
        
        guard !images.isEmpty, let firstFrame = images.first else {
            loadPhoto(url: url)
            return
        }
        
        let safeTotal = max(0.1, totalDuration)
        var keyTimes: [NSNumber] = []
        var elapsed: Double = 0.0
        for d in durations {
            keyTimes.append(NSNumber(value: elapsed / safeTotal))
            elapsed += d
        }
        
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        contentLayer.contents = firstFrame
        contentLayer.contentsGravity = currentContentsGravity
        
        let animation = CAKeyframeAnimation(keyPath: "contents")
        animation.values = images
        animation.keyTimes = keyTimes
        animation.calculationMode = .discrete
        animation.duration = safeTotal
        animation.repeatCount = .infinity
        animation.isRemovedOnCompletion = false
        contentLayer.add(animation, forKey: "gifAnimation")
        CATransaction.commit()
        
        if AppSettings.shared.isPausedByUser {
            pause()
        } else {
            isPlaying = true
        }
    }
    
    private func loadPhoto(url: URL) {
        self.isStaticImage = true
        self.isGIF = false
        contentLayer.removeAnimation(forKey: "gifAnimation")
        
        var cgImage: CGImage?
        let options: [CFString: Any] = [
            kCGImageSourceShouldCache: true,
            kCGImageSourceShouldCacheImmediately: true
        ]
        if let source = CGImageSourceCreateWithURL(url as CFURL, options as CFDictionary) {
            cgImage = CGImageSourceCreateImageAtIndex(source, 0, options as CFDictionary)
        }
        if cgImage == nil, let image = NSImage(contentsOf: url) {
            var rect = NSRect(origin: .zero, size: image.size)
            cgImage = image.cgImage(forProposedRect: &rect, context: nil, hints: nil)
        }
        
        guard let finalCG = cgImage else {
            print("⚠️ VideoPlayerView: Failed to decode image at \(url.path)")
            return
        }
        
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        contentLayer.contents = finalCG
        contentLayer.contentsGravity = currentContentsGravity
        CATransaction.commit()
    }
    
    private func loadVideo(url: URL) {
        self.isStaticImage = false
        self.isGIF = false
        self.activeTargetFramerate = AppSettings.shared.targetFramerate
        contentLayer.removeAnimation(forKey: "gifAnimation")
        contentLayer.speed = 1.0
        contentLayer.timeOffset = 0.0
        
        let asset = AVURLAsset(url: url, options: [
            AVURLAssetPreferPreciseDurationAndTimingKey: false
        ])
        
        guard !asset.tracks(withMediaType: .video).isEmpty else {
            print("⚠️ VideoPlayerView: No video track found at \(url.path)")
            return
        }
        
        // Immediate poster frame: ensures the user never sees a black flash while the video buffers
        let gen = AVAssetImageGenerator(asset: asset)
        gen.appliesPreferredTrackTransform = true
        gen.maximumSize = CGSize(width: 1920, height: 1080)
        let time = CMTime(seconds: 0.1, preferredTimescale: 600)
        if let poster = (try? gen.copyCGImage(at: time, actualTime: nil)) ?? (try? gen.copyCGImage(at: .zero, actualTime: nil)) {
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            contentLayer.contents = poster
            contentLayer.contentsGravity = currentContentsGravity
            CATransaction.commit()
        }
        
        let playerItem = AVPlayerItem(asset: asset)
        playerItem.preferredForwardBufferDuration = 2.0
        
        // Honor targetFramerate setting when lower than source nominal frame rate
        if let track = asset.tracks(withMediaType: .video).first,
           activeTargetFramerate > 0,
           track.nominalFrameRate > Float(activeTargetFramerate) + 1.0 {
            let composition = AVMutableVideoComposition(propertiesOf: asset)
            if composition.renderSize.width > 0 && composition.renderSize.height > 0 {
                composition.frameDuration = CMTime(value: 1, timescale: Int32(activeTargetFramerate))
                playerItem.videoComposition = composition
            }
        }
        
        // Initialize an empty AVQueuePlayer when using AVPlayerLooper
        let queuePlayer = AVQueuePlayer()
        queuePlayer.actionAtItemEnd = .none
        queuePlayer.automaticallyWaitsToMinimizeStalling = false
        queuePlayer.preventsDisplaySleepDuringVideoPlayback = false
        if AppSettings.shared.isMuted {
            queuePlayer.volume = 0.0
            queuePlayer.isMuted = true
        }
        
        self.playerLooper = AVPlayerLooper(player: queuePlayer, templateItem: playerItem)
        
        let vLayer = AVPlayerLayer(player: queuePlayer)
        vLayer.frame = bounds
        vLayer.videoGravity = currentVideoGravity
        vLayer.autoresizingMask = [.layerWidthSizable, .layerHeightSizable]
        vLayer.drawsAsynchronously = true
        vLayer.actions = [
            "contents": NSNull(),
            "bounds": NSNull(),
            "position": NSNull()
        ]
        
        self.contentLayer.addSublayer(vLayer)
        self.playerLayer = vLayer
        self.player = queuePlayer
        
        applyAudioSettings()
        
        if !AppSettings.shared.isPausedByUser {
            queuePlayer.play()
            isPlaying = true
        }
    }
    
    public func pause() {
        if isGIF {
            if contentLayer.speed != 0.0 {
                let pausedTime = contentLayer.convertTime(CACurrentMediaTime(), from: nil)
                contentLayer.speed = 0.0
                contentLayer.timeOffset = pausedTime
            }
            isPlaying = false
        } else if !isStaticImage {
            player?.pause()
            isPlaying = false
        }
    }
    
    public func resume() {
        guard !AppSettings.shared.isPausedByUser else { return }
        if isGIF {
            if contentLayer.speed == 0.0 {
                let pausedTime = contentLayer.timeOffset
                contentLayer.speed = 1.0
                contentLayer.timeOffset = 0.0
                contentLayer.beginTime = 0.0
                let timeSincePause = contentLayer.convertTime(CACurrentMediaTime(), from: nil) - pausedTime
                contentLayer.beginTime = timeSincePause
            }
            isPlaying = true
        } else if !isStaticImage {
            player?.play()
            isPlaying = true
        }
    }
    
    public func applyAudioSettings() {
        guard !isStaticImage && !isGIF else { return }
        if AppSettings.shared.isMuted {
            player?.volume = 0.0
            player?.isMuted = true
        } else {
            player?.volume = AppSettings.shared.volume
            player?.isMuted = false
        }
    }
    
    public func cleanup() {
        playerLooper?.disableLooping()
        playerLooper = nil
        player?.pause()
        player?.removeAllItems()
        player = nil
        playerLayer?.removeFromSuperlayer()
        playerLayer = nil
        contentLayer.removeAnimation(forKey: "gifAnimation")
        contentLayer.speed = 1.0
        contentLayer.timeOffset = 0.0
        contentLayer.beginTime = 0.0
        contentLayer.contents = nil
        currentURL = nil
        isPlaying = false
        isStaticImage = false
        isGIF = false
    }
    
    deinit {
        cleanup()
    }
}
