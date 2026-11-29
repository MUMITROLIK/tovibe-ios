import Foundation

/// Made-up library for simulator screenshots (launch with `-demo 1 -screen now`).
enum Demo {
    static let screen = UserDefaults.standard.string(forKey: "screen") ?? ""

    static let library: Library = {
        let rows: [(String, String, String, Double)] = [
            ("Вечно в дороге", "OG Buda", "Опг сити", 182),
            ("Ночной город", "Платина", "Sport Car", 164),
            ("Холодный свет", "Heronwater", "Sunset", 201),
            ("Не звони", "Toxi$", "Pink Paradise", 147),
            ("Пыль", "GONE.Fludd", "Voodoo Child", 175),
            ("Север", "jtim", "Север", 192),
            ("Сигналы", "Noggano", "Первый холостой", 210),
            ("Неон", "Mayot", "Ghetto Garden", 158),
            ("Километры", "OG Buda", "Опг сити", 171),
            ("Тихо", "Heronwater", "Sunset", 186),
            ("Волны", "Платина", "Sport Car", 199),
            ("Утро", "jtim", "Север", 177),
        ]
        let tracks = rows.enumerated().map { i, r in
            Track(id: Int64(i + 1), title: r.0, artist: r.1, album: r.2, duration: r.3, kept: true, cover: false,
                  loudness: -9, added_at: Int64(1_700_000_000 + i * 1000), plays: Int64(20 - i))
        }
        let ids = tracks.map(\.id)
        return Library(
            tracks: tracks,
            liked: Array(ids.prefix(9)),
            playlists: [
                Playlist(id: 1, name: "Микс дня 1", tracks: Array(ids.shuffled().prefix(8)), cover: false, created_at: 1),
                Playlist(id: 2, name: "Открытия недели", tracks: Array(ids.reversed()), cover: false, created_at: 2),
                Playlist(id: 3, name: "Радар новинок", tracks: Array(ids.prefix(6)), cover: false, created_at: 3),
                Playlist(id: 4, name: "В машину", tracks: Array(ids.suffix(7)), cover: false, created_at: 4),
                Playlist(id: 5, name: "Ночь", tracks: Array(ids.prefix(5)), cover: false, created_at: 5),
                Playlist(id: 6, name: "Зал", tracks: ids, cover: false, created_at: 6),
            ],
            recent: Array(ids.prefix(8))
        )
    }()

    @MainActor static func prepare() {
        if ["now", "home", "library", "search", "playlist", "settings"].contains(screen) {
            Player.shared.demo(Array(library.tracks.prefix(9)), index: 0, at: 64)
        }
    }
}
