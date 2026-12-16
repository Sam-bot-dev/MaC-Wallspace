import Foundation

public struct CuratedCatalog {
    public static let categories = [
        "All",
        "Omarchy",
        "Animated (Live)",
        "Anime",
        "Middle-earth",
        "Outrun",
        "Catppuccin",
        "Tokyo Night",
        "Nord",
        "Gruvbox",
        "Nature",
        "Minimal",
        "Pixel & Retro",
        "Photos",
        "Custom"
    ]
    
    private static let rawBase = "https://raw.githubusercontent.com/dharmx/walls/main"
    private static let omarchyBase = "https://raw.githubusercontent.com/basecamp/omarchy/master/themes"
    private static let lotrBase = "https://raw.githubusercontent.com/omacom/omarchy-lotr-theme/main/backgrounds/intros"
    private static let catppuccinBase = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/landscapes"
    
    private static let baseItems: [WallpaperItem] = [
        // MARK: - Omarchy Live / Animated Video & GIF Loops (Bundled Offline)
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000001")!,
            title: "Anime Sky & Train Station",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 41.7,
            thumbnailUrl: "preview_lofi_headphones.jpg",
            videoUrl: "\(rawBase)/animated/anime-school-girl-watching-the-sky-at-the-train-station-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000002")!,
            title: "Berserk: Manga Eclipse Live",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 24.1,
            thumbnailUrl: "preview_berserk.jpg",
            videoUrl: "\(rawBase)/animated/berserk-manga-eclipse-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000003")!,
            title: "Bocchi The Rock: Train Journey",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 37.4,
            thumbnailUrl: "preview_bocchi.jpg",
            videoUrl: "\(rawBase)/animated/kessoku-band-in-the-train-bocchi-the-rock-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000004")!,
            title: "Studio Ghibli: Totoro Starry Night",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 38.0,
            thumbnailUrl: "preview_totoro.jpg",
            videoUrl: "\(rawBase)/animated/totoro-starry-night-sky-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000005")!,
            title: "Totoro in the Rain",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 27.2,
            thumbnailUrl: "preview_totoro_rain.jpg",
            videoUrl: "\(rawBase)/animated/totoro-in-the-rain-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000006")!,
            title: "Sailor Moon: Retro Rainy Window",
            category: "Anime",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_sailor_moon.jpg",
            videoUrl: "\(rawBase)/animated/sailor-moon-window.gif",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000007")!,
            title: "Yor Forger: Assassin Stance",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 47.8,
            thumbnailUrl: "preview_yor_forger.jpg",
            videoUrl: "\(rawBase)/animated/yor-forger-bloody-needles-spy-x-family-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000008")!,
            title: "Zero Two: Darling Drift",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 30.7,
            thumbnailUrl: "preview_zero_two.jpg",
            videoUrl: "\(rawBase)/animated/zero-two-bouncing-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000009")!,
            title: "Star Wars: Ghibli Style",
            category: "Anime",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 33.0,
            thumbnailUrl: "preview_star_wars_ghibli.jpg",
            videoUrl: "\(rawBase)/animated/star-wars-ghibli-style-moewalls-com.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000010")!,
            title: "Pixel Cozy Fireplace",
            category: "Minimal",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_fireplace.jpg",
            videoUrl: "\(rawBase)/animated/fireplace.gif",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000011")!,
            title: "Retro Pixel Moon Orbit",
            category: "Minimal",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 2.7,
            thumbnailUrl: "preview_moon_pixel.jpg",
            videoUrl: "\(rawBase)/animated/moon.gif",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000012")!,
            title: "Lofi Rain Cityscape",
            category: "Anime",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 2.4,
            thumbnailUrl: "preview_city_rain.jpg",
            videoUrl: "\(rawBase)/animated/city.gif",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "A1111111-0000-0000-0000-000000000013")!,
            title: "Breathe: Calming Minimal Loop",
            category: "Minimal",
            resolution: "1080p (Smooth)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_breathe.jpg",
            videoUrl: "\(rawBase)/animated/breathe.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111111")!,
            title: "Hawthorn Ambient Loop",
            category: "Nature",
            resolution: "1080p (60 FPS)",
            fileSizeMB: 33.3,
            thumbnailUrl: "preview_hawthorn.jpg",
            videoUrl: "\(rawBase)/animated/hawthorn.mp4",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "22222222-2222-2222-2222-222222222222")!,
            title: "Retro Cube Motion Loop",
            category: "Minimal",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1.8,
            thumbnailUrl: "preview_box_gif.jpg",
            videoUrl: "\(rawBase)/animated/box.gif",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "33333333-3333-3333-3333-333333333333")!,
            title: "Midnight Pulse Loop",
            category: "Minimal",
            resolution: "1080p (Smooth)",
            fileSizeMB: 0.1,
            thumbnailUrl: "preview_pulse_loop.jpg",
            videoUrl: "\(rawBase)/animated/qo1zd98o0ghb1.mp4",
            author: "Omarchy (dharmx/walls)"
        ),

        // MARK: - Omarchy Outrun & Synthwave Retinas (Bundled Static Photos)
        WallpaperItem(
            id: UUID(uuidString: "B1111111-0000-0000-0000-000000000001")!,
            title: "Outrun Sunset Skyline",
            category: "Outrun",
            resolution: "Retina 4K (0% CPU)",
            fileSizeMB: 1.9,
            thumbnailUrl: "preview_outrun_sunset.jpg",
            videoUrl: "\(rawBase)/outrun/a_city_skyline_with_a_sunset_in_the_background.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "B1111111-0000-0000-0000-000000000002")!,
            title: "Neon Sports Car Cyberpunk",
            category: "Outrun",
            resolution: "Retina 4K (0% CPU)",
            fileSizeMB: 9.4,
            thumbnailUrl: "preview_neon_car.jpg",
            videoUrl: "\(rawBase)/outrun/a_sports_car_with_neon_lights.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "B1111111-0000-0000-0000-000000000003")!,
            title: "Purple Glow Gas Station",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_purple_gas.jpg",
            videoUrl: "\(rawBase)/outrun/a_gas_station_with_purple_lights.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "B1111111-0000-0000-0000-000000000004")!,
            title: "Night City Glowing Signs",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.3,
            thumbnailUrl: "preview_night_signs.jpg",
            videoUrl: "\(rawBase)/outrun/a_street_with_buildings_and_signs.png",
            author: "Omarchy (dharmx/walls)"
        ),

        // MARK: - Omarchy Nord & Gruvbox Themes (Bundled Static Photos)
        WallpaperItem(
            id: UUID(uuidString: "C1111111-0000-0000-0000-000000000001")!,
            title: "Nordic Mountain Snowscape",
            category: "Nord",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.9,
            thumbnailUrl: "preview_nord_mountains.jpg",
            videoUrl: "\(rawBase)/nord/a_landscape_of_mountains_and_snow.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "C1111111-0000-0000-0000-000000000002")!,
            title: "Gruvbox Mountain Forest",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_gruvbox_forest.jpg",
            videoUrl: "\(rawBase)/gruvbox/a_landscape_with_mountains_and_trees.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "C1111111-0000-0000-0000-000000000003")!,
            title: "Nord Alpine Mountain Lake",
            category: "Nord",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_nord_lake.jpg",
            videoUrl: "\(rawBase)/nord/a_lake_with_mountains_and_trees.jpg",
            author: "Omarchy (dharmx/walls)"
        ),

        // MARK: - Omarchy Nature & Minimal Themes (Bundled Static Photos)
        WallpaperItem(
            id: UUID(uuidString: "D1111111-0000-0000-0000-000000000001")!,
            title: "Ocean Cliffs & Breaking Waves",
            category: "Nature",
            resolution: "Retina 4K (0% CPU)",
            fileSizeMB: 2.0,
            thumbnailUrl: "preview_nature_cliffs.jpg",
            videoUrl: "\(rawBase)/nature/a_beach_with_waves_and_cliffs.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "D1111111-0000-0000-0000-000000000002")!,
            title: "Bamboo Forest Solitude",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.1,
            thumbnailUrl: "preview_nature_bamboo.jpg",
            videoUrl: "\(rawBase)/nature/a_group_of_bamboo_trees.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "D1111111-0000-0000-0000-000000000003")!,
            title: "Minimalist Pink Blossom Tree",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_minimal_tree.jpg",
            videoUrl: "\(rawBase)/minimal/a_tree_with_pink_leaves.jpg",
            author: "Omarchy (dharmx/walls)"
        ),

        // MARK: - Omarchy LOTR 4K Live Intros (omacom/omarchy-lotr-theme)
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000001")!,
            title: "Middle-earth: Bag End Dawn",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 12.2,
            thumbnailUrl: "preview_lotr_bag_end.jpg",
            videoUrl: "\(lotrBase)/1-bag-end.mp4",
            author: "Omarchy LOTR (omacom)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000002")!,
            title: "Middle-earth: Rivendell Falls",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 26.0,
            thumbnailUrl: "preview_lotr_rivendell.jpg",
            videoUrl: "\(lotrBase)/2-rivendell.mp4",
            author: "Omarchy LOTR (omacom)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000003")!,
            title: "Middle-earth: Doriath Forest",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 17.9,
            thumbnailUrl: "preview_lotr_doriath.jpg",
            videoUrl: "\(lotrBase)/3-doriath.mp4",
            author: "Omarchy LOTR (omacom)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000004")!,
            title: "Middle-earth: Valinor Light",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 10.9,
            thumbnailUrl: "preview_lotr_valinor.jpg",
            videoUrl: "\(lotrBase)/4-valinor.mp4",
            author: "Omarchy LOTR (omacom)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000005")!,
            title: "Middle-earth: Rohan Plains",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 17.5,
            thumbnailUrl: "preview_lotr_rohan.jpg",
            videoUrl: "\(lotrBase)/5-rohan.mp4",
            author: "Omarchy LOTR (omacom)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000006")!,
            title: "Middle-earth: Gondor Citadel",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 16.3,
            thumbnailUrl: "preview_lotr_gondor.jpg",
            videoUrl: "\(lotrBase)/6-gondor.mp4",
            author: "Omarchy LOTR (omacom)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "E1111111-0000-0000-0000-000000000007")!,
            title: "Middle-earth: Smoke Rings",
            category: "Middle-earth",
            resolution: "4K (Live Loop)",
            fileSizeMB: 3.1,
            thumbnailUrl: "preview_lotr_smoke_rings.jpg",
            videoUrl: "\(lotrBase)/7-smoke-rings.mp4",
            author: "Omarchy LOTR (omacom)"
        ),

        // MARK: - Official Omarchy Theme Wallpapers (basecamp/omarchy)
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000001")!,
            title: "Omarchy Catppuccin: Totoro",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_omarchy_catppuccin_totoro.jpg",
            videoUrl: "\(omarchyBase)/catppuccin/backgrounds/1-totoro.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000002")!,
            title: "Omarchy Catppuccin: Waves",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.3,
            thumbnailUrl: "preview_omarchy_catppuccin_waves.jpg",
            videoUrl: "\(omarchyBase)/catppuccin/backgrounds/2-waves.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000003")!,
            title: "Omarchy Ethereal: Cosmic",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.4,
            thumbnailUrl: "preview_omarchy_ethereal.jpg",
            videoUrl: "\(omarchyBase)/ethereal/backgrounds/1-cosmic.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000004")!,
            title: "Omarchy Everforest: Tree Tops",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_omarchy_everforest.jpg",
            videoUrl: "\(omarchyBase)/everforest/backgrounds/1-tree-tops.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000005")!,
            title: "Omarchy Hackerman: Synth Scape",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.2,
            thumbnailUrl: "preview_omarchy_hackerman.jpg",
            videoUrl: "\(omarchyBase)/hackerman/backgrounds/1-synth-scape.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000006")!,
            title: "Omarchy Kanagawa: Great Wave",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.6,
            thumbnailUrl: "preview_omarchy_kanagawa.jpg",
            videoUrl: "\(omarchyBase)/kanagawa/backgrounds/1-kanagawa.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000007")!,
            title: "Omarchy Matte Black: Ship at Sea",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.6,
            thumbnailUrl: "preview_omarchy_matte_black.jpg",
            videoUrl: "\(omarchyBase)/matte-black/backgrounds/0-ship-at-sea.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000008")!,
            title: "Omarchy Nord: Black Moon",
            category: "Nord",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.1,
            thumbnailUrl: "preview_omarchy_nord_moon.jpg",
            videoUrl: "\(omarchyBase)/nord/backgrounds/0-black-moon.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000009")!,
            title: "Omarchy Osaka Jade: Glowing City",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.3,
            thumbnailUrl: "preview_omarchy_osaka_jade.jpg",
            videoUrl: "\(omarchyBase)/osaka-jade/backgrounds/1-glowing-city.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000010")!,
            title: "Omarchy Retro-82: Zen Boat",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.5,
            thumbnailUrl: "preview_omarchy_retro82.jpg",
            videoUrl: "\(omarchyBase)/retro-82/backgrounds/5-zen-boat.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000011")!,
            title: "Omarchy Rose Pine: Botanical",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_omarchy_rose_pine.jpg",
            videoUrl: "\(omarchyBase)/rose-pine/backgrounds/3-omarchy-plants.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F1111111-0000-0000-0000-000000000012")!,
            title: "Omarchy Tokyo Night: Cityscape",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.3,
            thumbnailUrl: "preview_omarchy_tokyo_night.jpg",
            videoUrl: "\(omarchyBase)/tokyo-night/backgrounds/4-oma-cityscape.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),

        // MARK: - Additional Curated dharmx/walls Categories
        WallpaperItem(
            id: UUID(uuidString: "F2222222-0000-0000-0000-000000000001")!,
            title: "Pixel Retro Workstation",
            category: "Pixel & Retro",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_pixel_room.jpg",
            videoUrl: "\(rawBase)/pixel/a_computer_room_with_a_desk_and_a_computer_monitor.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F2222222-0000-0000-0000-000000000002")!,
            title: "Stalenhag: Snowy Road Machines",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_stalenhag_snow.jpg",
            videoUrl: "\(rawBase)/stalenhag/a_snow_covered_road_with_two_large_machines.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F2222222-0000-0000-0000-000000000003")!,
            title: "Evangelion: Monochrome Unit",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_evangelion_halo.jpg",
            videoUrl: "\(rawBase)/evangelion/a_black_and_white_drawing_of_a_robot_with_a_halo.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F2222222-0000-0000-0000-000000000004")!,
            title: "Vaporwave Sunset Marfa Lights",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_wave_marfa.jpg",
            videoUrl: "\(rawBase)/wave/a_sunset_over_a_body_of_water_with_Marfa_lights_in_the_background.png",
            author: "Omarchy (dharmx/walls)"
        ),

        // MARK: - Catppuccin Landscapes (zhichaoh/catppuccin-wallpapers)
        WallpaperItem(
            id: UUID(uuidString: "F3333333-0000-0000-0000-000000000001")!,
            title: "Catppuccin: Salty Mountains",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.0,
            thumbnailUrl: "preview_catppuccin_mountains.jpg",
            videoUrl: "\(catppuccinBase)/salty_mountains.png",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F3333333-0000-0000-0000-000000000002")!,
            title: "Catppuccin: Rainy Night Street",
            category: "Catppuccin",
            resolution: "Retina 4K (0% CPU)",
            fileSizeMB: 3.6,
            thumbnailUrl: "preview_catppuccin_rainnight.jpg",
            videoUrl: "\(catppuccinBase)/Rainnight.jpg",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "F3333333-0000-0000-0000-000000000003")!,
            title: "Catppuccin: Tropic Island Dusk",
            category: "Catppuccin",
            resolution: "Retina 4K (0% CPU)",
            fileSizeMB: 4.0,
            thumbnailUrl: "preview_catppuccin_tropic.jpg",
            videoUrl: "\(catppuccinBase)/tropic_island_evening.jpg",
            author: "zhichaoh/catppuccin-wallpapers"
        )
    ]

    private static let expandedPack1: [WallpaperItem] = [
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000001")!,
            title: "Matrix: Digital Rain",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 15.2,
            thumbnailUrl: "preview_ca_001.jpg",
            videoUrl: "https://raw.githubusercontent.com/bjarneo/omarchy-matrix-theme/master/backgrounds/5-digital-rain.mp4",
            author: "Omarchy Matrix (bjarneo)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000002")!,
            title: "Matrix: Wake Up",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 11.9,
            thumbnailUrl: "preview_ca_002.jpg",
            videoUrl: "https://raw.githubusercontent.com/bjarneo/omarchy-matrix-theme/master/backgrounds/intros/1-wake-up.mp4",
            author: "Omarchy Matrix (bjarneo)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000003")!,
            title: "Matrix: White Rabbit",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 6.3,
            thumbnailUrl: "preview_ca_003.jpg",
            videoUrl: "https://raw.githubusercontent.com/bjarneo/omarchy-matrix-theme/master/backgrounds/intros/2-white-rabbit.mp4",
            author: "Omarchy Matrix (bjarneo)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000004")!,
            title: "Matrix: Last Call",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 6.6,
            thumbnailUrl: "preview_ca_004.jpg",
            videoUrl: "https://raw.githubusercontent.com/bjarneo/omarchy-matrix-theme/master/backgrounds/intros/3-last-call.mp4",
            author: "Omarchy Matrix (bjarneo)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000005")!,
            title: "Matrix: Code Horizon",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 6.4,
            thumbnailUrl: "preview_ca_005.jpg",
            videoUrl: "https://raw.githubusercontent.com/bjarneo/omarchy-matrix-theme/master/backgrounds/intros/4-code-horizon.mp4",
            author: "Omarchy Matrix (bjarneo)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000006")!,
            title: "Snowlight Horizon",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_006.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Live%20Wallpapers/snowlight-horizon.960x540.mp4",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000007")!,
            title: "Iron Man",
            category: "Sci-Fi",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 6.3,
            thumbnailUrl: "preview_ca_007.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Live%20Wallpapers/Iron%20Man.mp4",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000008")!,
            title: "Anime Room",
            category: "Anime",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 7.9,
            thumbnailUrl: "preview_ca_008.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Live%20Wallpapers/Anime%20Room.mp4",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000009")!,
            title: "Anime Night Room",
            category: "Anime",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 7.9,
            thumbnailUrl: "preview_ca_009.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Live%20Wallpapers/Anime%20night%20Room.mp4",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000000A")!,
            title: "Chillhop White Oak",
            category: "Anime",
            resolution: "1080p (Live Loop)",
            fileSizeMB: 10.8,
            thumbnailUrl: "preview_ca_010.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Live%20Wallpapers/Chillhop%20-%20White%20Oak.mp4",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000000B")!,
            title: "Scene",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_011.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/scene.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000000C")!,
            title: "Salon",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_012.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/salon.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000000D")!,
            title: "Cat Run",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_013.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/cat%20run.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000000E")!,
            title: "Bored Pub",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_014.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/bored%20pub.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000000F")!,
            title: "Spring Evening",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_015.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/spring%20evening.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000010")!,
            title: "Night Walk",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_016.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/night%20walk.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000011")!,
            title: "Kyoto House",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_017.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/kyoto%20house.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000012")!,
            title: "Mincraft",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_018.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/mincraft.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000013")!,
            title: "Car Rushhour",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_ca_019.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/car%20rushhour.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000014")!,
            title: "C++ Donot",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_ca_020.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/c%2B%2B%20donot.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000015")!,
            title: "Medieval Place",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_021.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/medieval%20place.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000016")!,
            title: "Good Day",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_022.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/good%20day.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000017")!,
            title: "Home Sweet Home",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_023.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/home-sweet-home.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000018")!,
            title: "Spring Day",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_ca_024.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/spring%20day.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000019")!,
            title: "Balcony",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_ca_025.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/balcony.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000001A")!,
            title: "City",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_026.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/city.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000001B")!,
            title: "Feel Good",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_027.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/feel-good.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000001C")!,
            title: "Sunset City",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_028.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/sunset-city.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000001D")!,
            title: "Boat House Nord",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_029.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/boat%20house%20nord.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000001E")!,
            title: "Old Anime",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_030.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/old%20anime.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000001F")!,
            title: "Camerawowo",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_031.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/camerawowo.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000020")!,
            title: "Javtips",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_032.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/javtips.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000021")!,
            title: "Cyber Drive",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_033.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/cyber-drive.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000022")!,
            title: "Cyber",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1.2,
            thumbnailUrl: "preview_ca_034.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/cyber.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000023")!,
            title: "Dysopia",
            category: "Pixel & Retro",
            resolution: "GIF (0% CPU)",
            fileSizeMB: 1.2,
            thumbnailUrl: "preview_ca_035.jpg",
            videoUrl: "https://raw.githubusercontent.com/JoshuaThadi/Wall-E-Desk/main/Pixel-Art/dysopia.gif",
            author: "Wall-E-Desk (JoshuaThadi)"
        )
    ]

    private static let expandedPack2: [WallpaperItem] = [
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000024")!,
            title: "Omarchy Catppuccin Latte: Color Fade",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_ca_036.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/catppuccin-latte/backgrounds/1-color-fade.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000025")!,
            title: "Omarchy Catppuccin: Blue Eye",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_037.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/catppuccin/backgrounds/3-blue-eye.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000026")!,
            title: "Omarchy Ethereal: Meadow",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.8,
            thumbnailUrl: "preview_ca_038.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/ethereal/backgrounds/2-meadow.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000027")!,
            title: "Omarchy Flexoki Light: Orb",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_039.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/flexoki-light/backgrounds/1-orb.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000028")!,
            title: "Omarchy Gruvbox: The Backwater",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.9,
            thumbnailUrl: "preview_ca_040.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/gruvbox/backgrounds/1-the-backwater.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000029")!,
            title: "Omarchy Gruvbox: Flower Basket",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.2,
            thumbnailUrl: "preview_ca_041.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/gruvbox/backgrounds/2-flower-basket.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000002A")!,
            title: "Omarchy Gruvbox: Village Square",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.8,
            thumbnailUrl: "preview_ca_042.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/gruvbox/backgrounds/3-village-square.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000002B")!,
            title: "Omarchy Gruvbox: Idyllic Procession",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.8,
            thumbnailUrl: "preview_ca_043.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/gruvbox/backgrounds/4-idyllic-procession.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000002C")!,
            title: "Omarchy Gruvbox: Leaves",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_044.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/gruvbox/backgrounds/5-leaves.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000002D")!,
            title: "Omarchy Hackerman: Geometric",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.8,
            thumbnailUrl: "preview_ca_045.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/hackerman/backgrounds/2-geometric.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000002E")!,
            title: "Omarchy Lumon: United In Severance",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.1,
            thumbnailUrl: "preview_ca_046.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/lumon/backgrounds/01-united-in-severance.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000002F")!,
            title: "Omarchy Lumon: Opinions Equally",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2,
            thumbnailUrl: "preview_ca_047.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/lumon/backgrounds/02-opinions-equally.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000030")!,
            title: "Omarchy Matte Black: Dark Waters",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_048.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/matte-black/backgrounds/1-dark-waters.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000031")!,
            title: "Omarchy Matte Black: Dot Hands",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_049.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/matte-black/backgrounds/2-dot-hands.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000032")!,
            title: "Omarchy Miasma: Nature Of Fear",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_ca_050.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/miasma/backgrounds/01-nature-of-fear.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000033")!,
            title: "Omarchy Miasma: Crowned",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_051.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/miasma/backgrounds/02-crowned.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000034")!,
            title: "Omarchy Nord: City View",
            category: "Nord",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_052.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/nord/backgrounds/1-city-view.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000035")!,
            title: "Omarchy Nord: Night Hawks",
            category: "Nord",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_ca_053.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/nord/backgrounds/2-night-hawks.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000036")!,
            title: "Omarchy Osaka Jade: Shaded Entrance",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_054.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/osaka-jade/backgrounds/2-shaded-entrance.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000037")!,
            title: "Omarchy Osaka Jade: Mountain Moon",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.1,
            thumbnailUrl: "preview_ca_055.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/osaka-jade/backgrounds/3-mountain-moon.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000038")!,
            title: "Omarchy Retro 82: In The Groove",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_ca_056.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/1-in-the-groove.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000039")!,
            title: "Omarchy Retro 82: Dusk Guardian",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_057.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/2-dusk-guardian.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000003A")!,
            title: "Omarchy Retro 82: Glassy Lines",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.4,
            thumbnailUrl: "preview_ca_058.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/3-glassy-lines.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000003B")!,
            title: "Omarchy Retro 82: Gateway",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_ca_059.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/4-gateway.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000003C")!,
            title: "Omarchy Retro 82: Abstract Pyramids",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.4,
            thumbnailUrl: "preview_ca_060.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/6-abstract-pyramids.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000003D")!,
            title: "Omarchy Retro 82: The Journey",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.4,
            thumbnailUrl: "preview_ca_061.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/7-the-journey.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000003E")!,
            title: "Omarchy Retro 82: Glitter Glass",
            category: "Outrun",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_062.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/retro-82/backgrounds/8-glitter-glass.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000003F")!,
            title: "Omarchy Ristretto: Launch",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_063.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/ristretto/backgrounds/0-launch.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000040")!,
            title: "Omarchy Ristretto: Color Curves",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_064.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/ristretto/backgrounds/1-color-curves.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000041")!,
            title: "Omarchy Ristretto: Coffee Beans",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.5,
            thumbnailUrl: "preview_ca_065.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/ristretto/backgrounds/2-coffee-beans.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000042")!,
            title: "Omarchy Ristretto: Industrial Moon",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_ca_066.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/ristretto/backgrounds/3-industrial-moon.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000043")!,
            title: "Omarchy Rose Pine: Funky Shapes",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_067.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/rose-pine/backgrounds/1-funky-shapes.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000044")!,
            title: "Omarchy Rose Pine: Dot Map",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.2,
            thumbnailUrl: "preview_ca_068.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/rose-pine/backgrounds/2-dot-map.png",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000045")!,
            title: "Omarchy Tokyo Night: Swirl Buck",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.8,
            thumbnailUrl: "preview_ca_069.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/tokyo-night/backgrounds/0-swirl-buck.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000046")!,
            title: "Omarchy Tokyo Night: Sunset Lake",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.7,
            thumbnailUrl: "preview_ca_070.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/tokyo-night/backgrounds/1-sunset-lake.png",
            author: "Omarchy (basecamp/omarchy)"
        )
    ]

    private static let expandedPack3: [WallpaperItem] = [
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000047")!,
            title: "Omarchy Tokyo Night: Pawel Czerwinski",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 4.6,
            thumbnailUrl: "preview_ca_071.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/tokyo-night/backgrounds/2-pawel-czerwinski.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000048")!,
            title: "Omarchy Tokyo Night: Milad Fakurian",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_072.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/tokyo-night/backgrounds/3-milad-fakurian.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000049")!,
            title: "Omarchy Tokyo Night: Oma",
            category: "Tokyo Night",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_073.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/tokyo-night/backgrounds/5-oma.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000004A")!,
            title: "Omarchy Vantablack: Dot Hands",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_074.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/vantablack/backgrounds/0-dot-hands.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000004B")!,
            title: "Omarchy Vantablack: Twisted Stairs",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_075.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/vantablack/backgrounds/1-twisted-stairs.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000004C")!,
            title: "Omarchy Vantablack: Layers Deep",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_076.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/vantablack/backgrounds/2-layers-deep.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000004D")!,
            title: "Omarchy Vantablack: Layers Stacked",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_077.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/vantablack/backgrounds/3-layers-stacked.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000004E")!,
            title: "Omarchy White: White",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_078.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/white/backgrounds/1-white.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000004F")!,
            title: "Omarchy White: White",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_079.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/white/backgrounds/2-white.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000050")!,
            title: "Omarchy White: White",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2,
            thumbnailUrl: "preview_ca_080.jpg",
            videoUrl: "https://raw.githubusercontent.com/basecamp/omarchy/master/themes/white/backgrounds/3-white.jpg",
            author: "Omarchy (basecamp/omarchy)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000051")!,
            title: "Abstract: A Black And White Drawing Of",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_081.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/abstract/a_black_and_white_drawing_of_a_person_with_a_blindfold.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000052")!,
            title: "Abstract: A Black And White Image Of",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_082.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/abstract/a_black_and_white_image_of_a_group_of_people.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000053")!,
            title: "Abstract: A Black And White Logo",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_083.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/abstract/a_black_and_white_logo.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000054")!,
            title: "Abstract: A Black And White Maze",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_084.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/abstract/a_black_and_white_maze.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000055")!,
            title: "Aerial: A Aerial View Of A Mountain",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_085.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/aerial/a_aerial_view_of_a_mountain.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000056")!,
            title: "Aerial: A Aerial View Of A Snowy",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_086.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/aerial/a_aerial_view_of_a_snowy_mountain_range.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000057")!,
            title: "Aerial: A Aerial View Of A Snowy",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_087.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/aerial/a_aerial_view_of_a_snowy_mountain_range_01.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000058")!,
            title: "Aerial: A Beach With Waves Crashing On",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3,
            thumbnailUrl: "preview_ca_088.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/aerial/a_beach_with_waves_crashing_on_the_shore.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000059")!,
            title: "Anime: A Beach With A Bridge And",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_089.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/anime/a_beach_with_a_bridge_and_trees.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000005A")!,
            title: "Anime: A Beach With A Bridge And",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_090.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/anime/a_beach_with_a_bridge_and_trees_01.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000005B")!,
            title: "Anime: A Bench In A Bamboo Forest",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.8,
            thumbnailUrl: "preview_ca_091.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/anime/a_bench_in_a_bamboo_forest.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000005C")!,
            title: "Anime: A Bench Next To A River",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_092.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/anime/a_bench_next_to_a_river.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000005D")!,
            title: "Architecture: A Bridge With Lights On It",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_093.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/architecture/a_bridge_with_lights_on_it.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000005E")!,
            title: "Architecture: A Building With A Balcony",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_094.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/architecture/a_building_with_a_balcony.jpeg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000005F")!,
            title: "Architecture: A Building With A Drone On",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.7,
            thumbnailUrl: "preview_ca_095.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/architecture/a_building_with_a_drone_on_top.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000060")!,
            title: "Architecture: A Building With A Sign On",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.9,
            thumbnailUrl: "preview_ca_096.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/architecture/a_building_with_a_sign_on_it.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000061")!,
            title: "Calm: A Beach With Trees On The",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_097.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/calm/a_beach_with_trees_on_the_side.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000062")!,
            title: "Calm: A Bed With A View Of",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.4,
            thumbnailUrl: "preview_ca_098.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/calm/a_bed_with_a_view_of_trees_outside.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000063")!,
            title: "Calm: A Boat On The Water",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.3,
            thumbnailUrl: "preview_ca_099.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/calm/a_boat_on_the_water.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000064")!,
            title: "Calm: A Group Of Wooden Posts In",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.4,
            thumbnailUrl: "preview_ca_100.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/calm/a_group_of_wooden_posts_in_water.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000065")!,
            title: "Cherry: A Branch With Pink Flowers",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_101.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/cherry/a_branch_with_pink_flowers.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000066")!,
            title: "Cherry: A Branch With Pink Flowers 01",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.6,
            thumbnailUrl: "preview_ca_102.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/cherry/a_branch_with_pink_flowers_01.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000067")!,
            title: "Cherry: A Branch With Pink Flowers 02",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_103.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/cherry/a_branch_with_pink_flowers_02.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000068")!,
            title: "Cherry: A Branch With White Flowers",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.1,
            thumbnailUrl: "preview_ca_104.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/cherry/a_branch_with_white_flowers.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000069")!,
            title: "Digital: A Car Driving On A Road",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_105.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/digital/a_car_driving_on_a_road_at_night.png",
            author: "Omarchy (dharmx/walls)"
        )
    ]

    private static let expandedPack4: [WallpaperItem] = [
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000006A")!,
            title: "Digital: A Car In A Field With",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.2,
            thumbnailUrl: "preview_ca_106.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/digital/a_car_in_a_field_with_trees_and_a_fire.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000006B")!,
            title: "Digital: A Car On A Road With",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.8,
            thumbnailUrl: "preview_ca_107.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/digital/a_car_on_a_road_with_purple_clouds_in_the_sky.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000006C")!,
            title: "Digital: A Car On The Road",
            category: "Sci-Fi",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.9,
            thumbnailUrl: "preview_ca_108.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/digital/a_car_on_the_road.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000006D")!,
            title: "Evangelion: A Black And White Cartoon Of",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_109.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/evangelion/a_black_and_white_cartoon_of_a_robot.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000006E")!,
            title: "Evangelion: A Black And White Poster With",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.4,
            thumbnailUrl: "preview_ca_110.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/evangelion/a_black_and_white_poster_with_a_person_on_a_black_mask.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000006F")!,
            title: "Evangelion: A Cartoon Of A Man Flying",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_111.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/evangelion/a_cartoon_of_a_man_flying_through_the_air.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000070")!,
            title: "Evangelion: A Cartoon Of A Robot And",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.2,
            thumbnailUrl: "preview_ca_112.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/evangelion/a_cartoon_of_a_robot_and_a_girl_looking_at_a_pink_background.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000071")!,
            title: "Flowers: A Basket Of Flowers",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_ca_113.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/flowers/a_basket_of_flowers.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000072")!,
            title: "Flowers: A Bouquet Of Flowers And Leaves",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_ca_114.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/flowers/a_bouquet_of_flowers_and_leaves.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000073")!,
            title: "Flowers: A Bouquet Of Flowers In A",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.6,
            thumbnailUrl: "preview_ca_115.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/flowers/a_bouquet_of_flowers_in_a_dark_room.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000074")!,
            title: "Flowers: A Bouquet Of Flowers In A",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.3,
            thumbnailUrl: "preview_ca_116.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/flowers/a_bouquet_of_flowers_in_a_vase.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000075")!,
            title: "Gruvbox: A Black And Red Animal Head",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_117.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/gruvbox/a_black_and_red_animal_head_with_horns.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000076")!,
            title: "Gruvbox: A Body Of Water With Buildings",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.6,
            thumbnailUrl: "preview_ca_118.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/gruvbox/a_body_of_water_with_buildings_in_the_background.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000077")!,
            title: "Gruvbox: A Cartoon Of A Cat Drinking",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_119.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/gruvbox/a_cartoon_of_a_cat_drinking_from_a_cup.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000078")!,
            title: "Gruvbox: A Cartoon Of A Character In",
            category: "Gruvbox",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_120.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/gruvbox/a_cartoon_of_a_character_in_armor.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000079")!,
            title: "Manga: A Black And White Comic Book",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.9,
            thumbnailUrl: "preview_ca_121.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/manga/a_black_and_white_comic_book_page_of_a_man%27s_face.jpeg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000007A")!,
            title: "Manga: A Black And White Drawing Of",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.4,
            thumbnailUrl: "preview_ca_122.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/manga/a_black_and_white_drawing_of_a_large_metal_structure.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000007B")!,
            title: "Manga: A Black And White Drawing Of",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.9,
            thumbnailUrl: "preview_ca_123.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/manga/a_black_and_white_drawing_of_a_man_with_his_mouth_open.jpeg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000007C")!,
            title: "Manga: A Black And White Drawing Of",
            category: "Anime",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_124.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/manga/a_black_and_white_drawing_of_a_person_holding_a_stick.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000007D")!,
            title: "Minimal: A Black Sky With White Dots",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_125.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/minimal/a_black_sky_with_white_dots.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000007E")!,
            title: "Minimal: A Cartoon Of A Island With",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_126.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/minimal/a_cartoon_of_a_island_with_a_bridge_and_trees.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000007F")!,
            title: "Minimal: A Cartoon Of A Island With",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_127.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/minimal/a_cartoon_of_a_island_with_a_bridge_and_trees_01.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000080")!,
            title: "Minimal: A Cartoon Of Trees And Clouds",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.4,
            thumbnailUrl: "preview_ca_128.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/minimal/a_cartoon_of_trees_and_clouds.png",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000081")!,
            title: "Monochrome: A Bird Flying Over A Mountain",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_129.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/monochrome/a_bird_flying_over_a_mountain.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000082")!,
            title: "Monochrome: A Black And White Building With",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.4,
            thumbnailUrl: "preview_ca_130.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/monochrome/a_black_and_white_building_with_a_fire_escape.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000083")!,
            title: "Monochrome: A Black And White Image Of",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.5,
            thumbnailUrl: "preview_ca_131.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/monochrome/a_black_and_white_image_of_a_hill.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000084")!,
            title: "Monochrome: A Black And White Photo Of",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.9,
            thumbnailUrl: "preview_ca_132.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/monochrome/a_black_and_white_photo_of_clouds.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000085")!,
            title: "Mountain: A Body Of Water With Rocks",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_133.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/mountain/a_body_of_water_with_rocks_and_a_cliff.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000086")!,
            title: "Mountain: A Castle On A Hill With",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.7,
            thumbnailUrl: "preview_ca_134.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/mountain/a_castle_on_a_hill_with_fog_with_Eltz_Castle_in_the_background.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000087")!,
            title: "Mountain: A City In The Distance With",
            category: "Nature",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1,
            thumbnailUrl: "preview_ca_135.jpg",
            videoUrl: "https://raw.githubusercontent.com/dharmx/walls/main/mountain/a_city_in_the_distance_with_clouds.jpg",
            author: "Omarchy (dharmx/walls)"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000088")!,
            title: "Catppuccin: Clearday",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.7,
            thumbnailUrl: "preview_ca_136.jpg",
            videoUrl: "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/landscapes/Clearday.jpg",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000089")!,
            title: "Catppuccin: Forrest",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.7,
            thumbnailUrl: "preview_ca_137.jpg",
            videoUrl: "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/landscapes/forrest.png",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000008A")!,
            title: "Catppuccin: Shaded Landscape",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.9,
            thumbnailUrl: "preview_ca_138.jpg",
            videoUrl: "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/landscapes/shaded_landscape.png",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000008B")!,
            title: "Catppuccin: Tropic Island Night",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 4,
            thumbnailUrl: "preview_ca_139.jpg",
            videoUrl: "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/landscapes/tropic_island_night.jpg",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000008C")!,
            title: "Catppuccin: Gradient Synth Cat",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.6,
            thumbnailUrl: "preview_ca_140.jpg",
            videoUrl: "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/minimalistic/gradient-synth-cat.png",
            author: "zhichaoh/catppuccin-wallpapers"
        )
    ]

    private static let expandedPack5: [WallpaperItem] = [
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000008D")!,
            title: "Catppuccin: Crystal Linux 4k",
            category: "Catppuccin",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_141.jpg",
            videoUrl: "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/main/os/crystal-linux-4k.png",
            author: "zhichaoh/catppuccin-wallpapers"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000008E")!,
            title: "Minimal: Aaron Campbell Trillectro",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 1.1,
            thumbnailUrl: "preview_ca_142.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/aaron_campbell-trillectro.png",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000008F")!,
            title: "Minimal: Acoolrocket Dalle2 Hokusai Non Prompt Landscape",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 3.3,
            thumbnailUrl: "preview_ca_143.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/acoolrocket-dalle2_hokusai_non--prompt_landscape.png",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000090")!,
            title: "Minimal: Afreen Red Sunset Horizon",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.8,
            thumbnailUrl: "preview_ca_144.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/afreen-red_sunset_horizon.png",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000091")!,
            title: "Minimal: Alejagalesa Camp",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_145.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alejagalesa-camp.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000092")!,
            title: "Minimal: Alejagalesa Modern Buildings",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_146.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alejagalesa-modern_buildings.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000093")!,
            title: "Minimal: Alejagalesa Multivist Landscape",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_147.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alejagalesa-multivist_landscape.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000094")!,
            title: "Minimal: Alejagalesa Starry Night",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_148.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alejagalesa-starry_night.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000095")!,
            title: "Minimal: Alejagalesa The Beach Neighborhood",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_149.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alejagalesa-the_beach_neighborhood.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000096")!,
            title: "Minimal: Alejagalesa The City",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.2,
            thumbnailUrl: "preview_ca_150.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alejagalesa-the_city.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000097")!,
            title: "Minimal: Alena Aenami 7pm",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.4,
            thumbnailUrl: "preview_ca_151.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alena_aenami-7pm.png",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000098")!,
            title: "Minimal: Alena Aenami Any Minute Now",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_152.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alena_aenami-any_minute_now.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-000000000099")!,
            title: "Minimal: Alena Aenami Around Us",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.4,
            thumbnailUrl: "preview_ca_153.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alena_aenami-around_us.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000009A")!,
            title: "Minimal: Alena Aenami Aurora Camping",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_154.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alena_aenami-aurora_camping.jpg",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000009B")!,
            title: "Minimal: Alena Aenami Autumn In Budapest",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 2.9,
            thumbnailUrl: "preview_ca_155.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alena_aenami-autumn_in_budapest.png",
            author: "DenverCoder1/minimalistic"
        ),
        WallpaperItem(
            id: UUID(uuidString: "CA000000-0000-0000-0000-00000000009C")!,
            title: "Minimal: Alena Aenami Away",
            category: "Minimal",
            resolution: "Retina HD (0% CPU)",
            fileSizeMB: 0.3,
            thumbnailUrl: "preview_ca_156.jpg",
            videoUrl: "https://raw.githubusercontent.com/DenverCoder1/minimalistic-wallpaper-collection/main/images/alena_aenami-away.jpg",
            author: "DenverCoder1/minimalistic"
        )
    ]

    public static let items: [WallpaperItem] = baseItems + expandedPack1 + expandedPack2 + expandedPack3 + expandedPack4 + expandedPack5
}
