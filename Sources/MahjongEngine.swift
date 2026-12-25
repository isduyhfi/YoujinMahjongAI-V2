import Foundation

enum MahjongEngine {
    static let copiesPerNumberedTile = 4
    static let redZhongCount = 4
    static let numberedTileCount = 27 * copiesPerNumberedTile
    static let totalTileCount = numberedTileCount + redZhongCount

    // 红中是花牌，不进入胡牌手牌；补中后应补摸一张牌。
    // 金牌是独立通配牌；红中永远不计入金牌数量。
    static func isWinningHand(_ tiles: [Tile], jokerCount: Int = 0) -> Bool {
        guard jokerCount >= 0, tiles.count + jokerCount == 14 else { return false }

        var counts = Array(repeating: 0, count: 27)
        for tile in tiles {
            guard let index = index(of: tile) else { return false }
            counts[index] += 1
            if counts[index] > 4 { return false }
        }

        // 尝试每一种对子：可由自然牌、金牌或两者组成。
        for pairIndex in 0..<27 {
            var remaining = counts
            var jokers = jokerCount
            let take = min(2, remaining[pairIndex])
            remaining[pairIndex] -= take
            jokers -= (2 - take)
            if jokers >= 0 && canMakeMelds(remaining, jokers: jokers) {
                return true
            }
        }

        // 也允许一对完全由两张金牌组成。
        if jokerCount >= 2 && canMakeMelds(counts, jokers: jokerCount - 2) {
            return true
        }
        return false
    }

    static func waitingTiles(for tiles: [Tile], jokerCount: Int = 0) -> [Tile] {
        guard tiles.count + jokerCount == 13 else { return [] }
        return Tile.allTypes.filter { candidate in
            let current = tiles.filter { $0 == candidate }.count
            guard current < 4 else { return false }
            return isWinningHand(tiles + [candidate], jokerCount: jokerCount)
        }
    }

    static func recommendedDiscards(from tiles: [Tile], jokerCount: Int = 0) -> [(tile: Tile, waits: [Tile])] {
        guard tiles.count + jokerCount == 14 else { return [] }
        var seen = Set<Tile>()
        var results: [(Tile, [Tile])] = []
        for tile in tiles where !seen.contains(tile) {
            seen.insert(tile)
            var hand = tiles
            guard let position = hand.firstIndex(of: tile) else { continue }
            hand.remove(at: position)
            results.append((tile, waitingTiles(for: hand, jokerCount: jokerCount)))
        }
        return results.sorted { $0.1.count > $1.1.count }
    }

    private static func index(of tile: Tile) -> Int? {
        guard (1...9).contains(tile.rank),
              let suitIndex = Suit.allCases.firstIndex(of: tile.suit) else { return nil }
        return suitIndex * 9 + tile.rank - 1
    }

    private static func canMakeMelds(_ counts: [Int], jokers: Int) -> Bool {
        guard jokers >= 0 else { return false }
        guard let first = counts.firstIndex(where: { $0 > 0 }) else {
            return jokers % 3 == 0
        }

        // 尝试以最小的一张牌组成刻子。
        var next = counts
        let have = min(3, next[first])
        next[first] -= have
        if canMakeMelds(next, jokers: jokers - (3 - have)) { return true }

        // 尝试顺子；同一花色内 rank 连续。
        let suitStart = (first / 9) * 9
        let rank = first % 9
        if rank <= 6 {
            var sequenceCounts = counts
            sequenceCounts[first] -= 1
            var missing = 0
            for offset in 1...2 {
                let idx = first + offset
                if idx >= suitStart && idx < suitStart + 9 && sequenceCounts[idx] > 0 {
                    sequenceCounts[idx] -= 1
                } else {
                    missing += 1
                }
            }
            if canMakeMelds(sequenceCounts, jokers: jokers - missing) { return true }
        }
        return false
    }
}
