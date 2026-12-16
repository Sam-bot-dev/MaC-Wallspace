#!/usr/bin/env swift
import Cocoa
import CoreGraphics

let args = CommandLine.arguments
let outputPath = args.count > 1 ? args[1] : "Resources/icon_assets/dmg_background.png"
let rootDir = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let wpDir = rootDir.appendingPathComponent("Resources/Wallpapers", isDirectory: true)

let ptW: CGFloat = 660
let ptH: CGFloat = 420
let pxW = 1320
let pxH = 840

let preferredURL = wpDir.appendingPathComponent("CA000000-0000-0000-0000-000000000039.jpg")
var chosenURL: URL? = FileManager.default.fileExists(atPath: preferredURL.path) ? preferredURL : nil
if chosenURL == nil, let files = try? FileManager.default.contentsOfDirectory(at: wpDir, includingPropertiesForKeys: [.fileSizeKey]) {
    chosenURL = files.filter {
        let ext = $0.pathExtension.lowercased()
        let size = (try? $0.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        return ["jpg", "jpeg", "png"].contains(ext) && size > 50_000
    }.randomElement()
}

// 2x Retina bitmap (1320x840 pixels mapped to 660x420 points = 144 DPI)
let rep = NSBitmapImageRep(
    bitmapDataPlanes: nil,
    pixelsWide: pxW,
    pixelsHigh: pxH,
    bitsPerSample: 8,
    samplesPerPixel: 4,
    hasAlpha: true,
    isPlanar: false,
    colorSpaceName: .deviceRGB,
    bytesPerRow: 0,
    bitsPerPixel: 0
)!
rep.size = NSSize(width: ptW, height: ptH)

NSGraphicsContext.saveGraphicsState()
let ctx = NSGraphicsContext(bitmapImageRep: rep)!
NSGraphicsContext.current = ctx

NSColor(red: 0.05, green: 0.055, blue: 0.07, alpha: 1.0).setFill()
NSRect(x: 0, y: 0, width: ptW, height: ptH).fill()

if let url = chosenURL, let img = NSImage(contentsOf: url) {
    let srcSize = img.size
    if srcSize.width > 0 && srcSize.height > 0 {
        let scale = max(ptW / srcSize.width, ptH / srcSize.height)
        let drawW = srcSize.width * scale
        let drawH = srcSize.height * scale
        let drawRect = NSRect(x: (ptW - drawW) / 2, y: (ptH - drawH) / 2, width: drawW, height: drawH)
        img.draw(in: drawRect, from: .zero, operation: .sourceOver, fraction: 1.0)
        print("✓ DMG background wallpaper: \(url.lastPathComponent)")
    }
}

NSColor(red: 0.03, green: 0.04, blue: 0.06, alpha: 0.37).setFill()
NSRect(x: 0, y: 0, width: ptW, height: ptH).fill()

func drawCenteredText(_ text: String, centerY: CGFloat, font: NSFont, color: NSColor) {
    let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: color]
    let str = NSAttributedString(string: text, attributes: attrs)
    let sz = str.size()
    str.draw(at: NSPoint(x: (ptW - sz.width) / 2, y: centerY - sz.height / 2))
}

let headerRect = NSRect(x: ptW / 2 - 145, y: ptH - 58, width: 290, height: 40)
let headerPath = NSBezierPath(roundedRect: headerRect, xRadius: 20, yRadius: 20)
NSColor(red: 0.04, green: 0.047, blue: 0.07, alpha: 0.88).setFill()
headerPath.fill()
NSColor(white: 1.0, alpha: 0.28).setStroke()
headerPath.lineWidth = 1.0
headerPath.stroke()

drawCenteredText("MaC Wallspace", centerY: ptH - 32, font: .boldSystemFont(ofSize: 16), color: .white)
drawCenteredText("Native Live Wallpaper Engine for Older Macs", centerY: ptH - 48, font: .systemFont(ofSize: 10), color: NSColor(white: 0.82, alpha: 0.95))

let arrowPath = NSBezierPath()
arrowPath.move(to: NSPoint(x: 220, y: 215))
arrowPath.curve(to: NSPoint(x: 440, y: 215), controlPoint1: NSPoint(x: 290, y: 265), controlPoint2: NSPoint(x: 370, y: 265))
arrowPath.lineWidth = 3.5
arrowPath.lineCapStyle = .round
NSColor(white: 0.98, alpha: 0.96).setStroke()
arrowPath.stroke()

let head = NSBezierPath()
head.move(to: NSPoint(x: 444, y: 213))
head.line(to: NSPoint(x: 428, y: 226))
head.line(to: NSPoint(x: 432, y: 210))
head.close()
NSColor(white: 0.98, alpha: 0.96).setFill()
head.fill()

drawCenteredText("drag and drop", centerY: 280, font: .boldSystemFont(ofSize: 14), color: .white)

let tipRect = NSRect(x: 50, y: 17, width: ptW - 100, height: 46)
let tipPath = NSBezierPath(roundedRect: tipRect, xRadius: 12, yRadius: 12)
NSColor(red: 0.04, green: 0.047, blue: 0.07, alpha: 0.88).setFill()
tipPath.fill()
NSColor(white: 1.0, alpha: 0.25).setStroke()
tipPath.lineWidth = 1.0
tipPath.stroke()

drawCenteredText("First Launch: Open Applications in Finder", centerY: 49, font: .boldSystemFont(ofSize: 11), color: NSColor(red: 1.0, green: 0.84, blue: 0.31, alpha: 1.0))
drawCenteredText("Right-Click 'Mac Wallspace' → Select 'Open' (Press Open twice to approve)", centerY: 31, font: .systemFont(ofSize: 10), color: NSColor(white: 0.90, alpha: 0.95))

NSGraphicsContext.restoreGraphicsState()

let pngData = rep.representation(using: .png, properties: [:])!
try pngData.write(to: URL(fileURLWithPath: outputPath))
print("✓ Created crisp 2x Retina DMG background at \(outputPath)")
