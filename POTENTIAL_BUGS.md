# Potential Bugs — MaC Wallspace

The following is a non-exhaustive list of potential bugs observed during a code review. No changes were made to the codebase.

---

## 1. Busy-wait spin loop (possible CPU burn / indefinite loop)

**File:** `Sources/MacWallspace/Utilities/SampleVideoGenerator.swift`
**Lines:** 267–303

`renderFrames(to:fps:totalFrames:frameRenderer:completion:)` spins on `writerInput.isReadyForMoreMediaData` in a tight `while` loop without any sleep or yield. This can burn a CPU core and loop indefinitely if the `AVAssetWriter` stalls or never becomes ready.

---

## 2. Clear Cache deletes built-in offline wallpapers

**File:** `Sources/MacWallspace/UI/Views/SettingsView.swift`
**Line:** 134

`clearCache()` only preserves `default_offline_loop.mp4`, but `SampleVideoGenerator` creates three built-in offline samples:
- `builtin_anime_sakura_60fps.mp4`
- `builtin_aurora_wave_60fps.mp4`
- `builtin_cosmic_warp_60fps.mp4`

Clearing the cache removes these offline wallpapers and breaks default playback on machines without network access.

---

## 3. Hardcoded absolute developer path

**File:** `Sources/MacWallspace/Utilities/SampleVideoGenerator.swift`
**Line:** 99

`generateAnimeSakuraLoop(to:completion:)` references:
```
/Users/sammy/Desktop/Code/MaC-Wallspace/Resources/icon_assets/anime_wallpaper.jpg
```

This path only exists on the original developer's machine and will not resolve for other users, so the anime loop may fall back to a gradient instead of the intended background image.

---

## 4. Curated catalog thumbnails never resolve

**Files:** `Sources/MacWallspace/Catalog/CuratedCatalog.swift` + `Sources/MacWallspace/UI/Views/WallpaperCardView.swift`

`CuratedCatalog.items` sets `thumbnailUrl` to relative filenames (e.g. `preview_lofi_headphones.jpg`, `preview_cosmic_nebula.jpg`) that do not exist on disk, and nothing generates thumbnails for curated items. Gallery cards therefore fall back to placeholder icons instead of previews.

---

## 5. No thumbnail generated after download

**File:** `Sources/MacWallspace/Catalog/WallpaperDownloader.swift`
**Lines:** 33–71

`urlSession(_:downloadTask:didFinishDownloadingTo:)` moves the downloaded file into place but never calls `WallpaperStore.generateThumbnail(for:destination:)`. Downloaded wallpapers keep a `thumbnailUrl` pointing to a non-existent path.

---

## 6. `endObserver` declared but never assigned

**File:** `Sources/MacWallspace/Engine/VideoPlayerView.swift`
**Lines:** 11, 252–255

`endObserver` is declared as `private var endObserver: NSObjectProtocol?` and is removed in `cleanup()`, but it is never assigned anywhere. The intended playback-end observation was never implemented, so end-of-video notifications are not observed through this path (looping relies on `AVPlayerLooper` instead).

---

## 7. Synchronous file I/O on the main thread during rendering

**File:** `Sources/MacWallspace/UI/Views/WallpaperCardView.swift`
**Lines:** 70–108

`thumbnailImage` is a computed property that performs repeated `FileManager.default.fileExists(atPath:)` stat calls while SwiftUI renders the body. This blocks the main thread and can cause UI jank while scrolling the gallery.

---

## 8. Auto-cycle ignores power/fullscreen/sleep settings

**File:** `Sources/MacWallspace/Catalog/PlaylistManager.swift`
**Lines:** 283–286

`setupAutoCycleTimer()` only skips cycling when `isPausedByUser` is true or when on battery. It does not check `pauseOnFullscreen`, `pauseOnLowBattery`, or display-sleep state, so wallpapers can auto-cycle during games, low battery, or while the display is sleeping — contradicting the power governor's intent.

---

## 9. Duplicate concurrent downloads possible

**File:** `Sources/MacWallspace/Catalog/WallpaperDownloader.swift`
**Lines:** 20–28

`downloadWallpaper(_:autoApply:)` does not check `isDownloading[item.id]` before creating a new `URLSessionDownloadTask`. Rapid repeated calls (e.g. spamming the Download button) can spawn duplicate tasks for the same wallpaper.

---

## 10. Fullscreen detection broken on multi-monitor setups

**File:** `Sources/MacWallspace/Engine/FullscreenDetector.swift`
**Lines:** 62–78

`detectIfFrontmostAppIsFullscreen()` compares the frontmost window's bounds against `NSScreen.main` regardless of which screen the app is actually on. On multi-monitor systems this can incorrectly pause or resume wallpapers.

---

## 11. `targetFramerate` setting has no effect

**Files:** `Sources/MacWallspace/Models/AppSettings.swift` vs `Sources/MacWallspace/Engine/VideoPlayerView.swift`

`AppSettings.targetFramerate` stores 24/30/60 FPS, but `VideoPlayerView` never caps, limits, or adjusts playback framerate based on this setting. Videos play at their source framerate regardless of the selected target.

---

## 12. Desktop not refreshed when active wallpaper is deleted

**File:** `Sources/MacWallspace/Catalog/WallpaperStore.swift`
**Lines:** 250–254

`deleteWallpaper(_:)` sets `activeWallpaper = nil` and calls `resetToDefault()`, but it does not notify `DesktopWindowManager` to reload or refresh the desktop windows. The desktop may keep showing the deleted media until another action triggers a refresh.

---

## 13. Desktop window can remain black

**File:** `Sources/MacWallspace/Engine/DesktopWindowManager.swift`
**Lines:** 116–118

`createWindow(for:)` claims the window is "NEVER unrendered black," but if no active/downloaded wallpaper exists, nothing is loaded into `playerView` and the window stays black.

---

## 14. Launch at Login broken outside a `.app` bundle

**File:** `Sources/MacWallspace/Utilities/LaunchAtLogin.swift`
**Line:** 30

`installLaunchAgent()` assumes `Bundle.main.bundleURL`/`Contents/MacOS/MacWallspace`. This fails when the app is run via `swift run` or other non-bundle layouts, so the launch agent points to a non-existent executable.

---

## 15. `quitApp` does not pause or clean up

**File:** `Sources/MacWallspace/UI/MenuBarController.swift`
**Line:** 265

`quitApp()` calls `NSApp.terminate(nil)` directly without pausing wallpapers or hiding desktop windows (unlike `uninstallApp()`, which does both).

---

## 16. Obscure discarded singleton initializers

**File:** `Sources/MacWallspace/AppDelegate.swift`
**Lines:** 18–19

`AppDelegate.applicationDidFinishLaunching` relies on side-effect initialization via `_ = PowerGovernor.shared` and `_ = FullscreenDetector.shared`. This is fragile and easy to miss during refactoring.

---

## 17. Redundant timer setup call

**File:** `Sources/MacWallspace/Catalog/PlaylistManager.swift`
**Lines:** 97–98

`restoreActivePlaylist()` invokes `setupAutoCycleTimer()` both through the `activePlaylistId` didSet observer and explicitly afterward. Harmless but redundant.

---

## How to use this file

Review each item and decide whether to fix, defer, or document as known behavior. No source files were modified in producing this list.
