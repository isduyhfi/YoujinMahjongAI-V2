import Foundation

enum Suit: String, CaseIterable, Identifiable {
    case wan = "万"
    case tong = "筒"
    case tiao = "条"

    var id: String { rawValue }
}

struct Tile: Hashable, Identifiable, CustomStringConvertible {
    let suit: Suit
    let rank: Int

    var id: String { "\(suit.rawValue)\(rank)" }
    var description: String { "\(rank)\(suit.rawValue)" }

    static let allTypes: [Tile] = Suit.allCases.flatMap { suit in
        (1...9).map { Tile(suit: suit, rank: $0) }
    }
}
