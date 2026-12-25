import XCTest
@testable import YoujinMahjongAI

final class MahjongEngineTests: XCTestCase {
    func testDeckCounts() {
        XCTAssertEqual(MahjongEngine.numberedTileCount, 108)
        XCTAssertEqual(MahjongEngine.totalTileCount, 112)
        XCTAssertEqual(Tile.allTypes.count, 27)
    }

    func testStandardWinningHand() {
        let hand = [
            Tile(suit: .wan, rank: 1), Tile(suit: .wan, rank: 2), Tile(suit: .wan, rank: 3),
            Tile(suit: .wan, rank: 4), Tile(suit: .wan, rank: 5), Tile(suit: .wan, rank: 6),
            Tile(suit: .tong, rank: 2), Tile(suit: .tong, rank: 3), Tile(suit: .tong, rank: 4),
            Tile(suit: .tiao, rank: 7), Tile(suit: .tiao, rank: 7), Tile(suit: .tiao, rank: 7),
            Tile(suit: .wan, rank: 9), Tile(suit: .wan, rank: 9)
        ]
        XCTAssertTrue(MahjongEngine.isWinningHand(hand))
    }

    func testRedZhongIsNotPartOfNumberedHandModel() {
        XCTAssertEqual(Tile.allTypes.count, 27)
    }
}
