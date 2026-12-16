import SwiftUI

public struct OnboardingView: View {
    @ObservedObject var store = WallpaperStore.shared
    @ObservedObject var settings = AppSettings.shared
    
    @State private var selectedOption: WallpaperPackOption = .all
    @State private var isInstalling: Bool = false
    @State private var progress: Double = 0.0
    @State private var statusText: String = "Preparing wallpapers..."
    
    public var onComplete: (() -> Void)?
    
    public init(onComplete: (() -> Void)? = nil) {
        self.onComplete = onComplete
    }
    
    private var allItemsCount: Int {
        store.packItems(for: .all).count
    }
    
    private var liveItemsCount: Int {
        store.packItems(for: .liveOnly).count
    }
    
    private var allSizeFormatted: String {
        formatSize(store.estimatedPackSizeMB(for: .all))
    }
    
    private var liveSizeFormatted: String {
        formatSize(store.estimatedPackSizeMB(for: .liveOnly))
    }
    
    private func formatSize(_ sizeMB: Double) -> String {
        if sizeMB >= 1024.0 {
            return String(format: "%.2f GB", sizeMB / 1024.0)
        }
        return String(format: "%.1f MB", sizeMB)
    }
    
    public var body: some View {
        VStack(spacing: 22) {
            VStack(spacing: 8) {
                Image(systemName: "sparkles.rectangle.stack")
                    .font(.system(size: 40, weight: .semibold))
                    .foregroundColor(.green)
                
                Text("Choose Your Wallpaper Pack")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("All wallpapers come bundled offline inside MaC Wallspace. Pick whether to install the full collection or only the live animated wallpapers to save disk space.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.top, 8)
            
            VStack(spacing: 12) {
                optionCard(
                    option: .all,
                    icon: "square.grid.2x2.fill",
                    title: "All Wallpapers (Live + Static)",
                    subtitle: "Installs all \(allItemsCount) bundled wallpapers — live 60 FPS videos, GIF loops & high-res Retina photos.",
                    sizeLabel: allSizeFormatted
                )
                
                optionCard(
                    option: .liveOnly,
                    icon: "play.rectangle.on.rectangle.fill",
                    title: "Only Live Wallpapers",
                    subtitle: "Installs only the \(liveItemsCount) animated live videos & GIF loops. Static photos remain uninstalled.",
                    sizeLabel: liveSizeFormatted
                )
            }
            
            if isInstalling {
                VStack(spacing: 8) {
                    ProgressView(value: progress, total: 1.0)
                        .progressViewStyle(LinearProgressViewStyle(tint: .green))
                    Text(statusText)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                .padding(.top, 4)
            } else {
                Button(action: installSelectedPack) {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                        Text(selectedOption == .all
                             ? "Install All Wallpapers (\(allSizeFormatted))"
                             : "Install Live Wallpapers Only (\(liveSizeFormatted))")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                }
                .buttonStyle(ProminentButtonStyle(backgroundColor: .green, foregroundColor: .black))
            }
        }
        .padding(28)
        .frame(width: 520)
        .background(Color(red: 0.06, green: 0.06, blue: 0.08))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.14), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.65), radius: 24, x: 0, y: 12)
    }
    
    @ViewBuilder
    private func optionCard(
        option: WallpaperPackOption,
        icon: String,
        title: String,
        subtitle: String,
        sizeLabel: String
    ) -> some View {
        let isSelected = (selectedOption == option)
        
        Button(action: {
            if !isInstalling {
                selectedOption = option
            }
        }) {
            HStack(alignment: .center, spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .green : .secondary)
                    .frame(width: 34)
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(title)
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                        Text(sizeLabel)
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(isSelected ? Color.green : Color.white.opacity(0.12))
                            .foregroundColor(isSelected ? .black : .white)
                            .cornerRadius(6)
                    }
                    
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(14)
            .background(isSelected ? Color.green.opacity(0.12) : Color(red: 0.10, green: 0.10, blue: 0.13))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.green : Color.white.opacity(0.1), lineWidth: isSelected ? 2 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func installSelectedPack() {
        isInstalling = true
        progress = 0.05
        store.installBundledPack(selectedOption, progress: { pct, msg in
            self.progress = pct
            self.statusText = msg
        }, completion: {
            self.isInstalling = false
            self.onComplete?()
        })
    }
}
