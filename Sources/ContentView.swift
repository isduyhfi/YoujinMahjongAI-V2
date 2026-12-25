import SwiftUI

struct ContentView: View {
    @State private var hand: [Tile] = []
    @State private var jokerCount = 0
    @State private var selectedSuit: Suit = .wan
    @State private var selectedRank = 1
    @State private var message = "先录入手牌，再点击分析。红中花牌不计入手牌。"

    private var waits: [Tile] {
        MahjongEngine.waitingTiles(for: hand, jokerCount: jokerCount)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("手牌录入") {
                    Picker("花色", selection: $selectedSuit) {
                        ForEach(Suit.allCases) { suit in
                            Text(suit.rawValue).tag(suit)
                        }
                    }
                    Picker("点数", selection: $selectedRank) {
                        ForEach(1...9, id: \.self) { rank in
                            Text("\(rank)").tag(rank)
                        }
                    }
                    Button("加入手牌") {
                        let tile = Tile(suit: selectedSuit, rank: selectedRank)
                        guard hand.filter({ $0 == tile }).count < 4, hand.count < 14 - jokerCount else {
                            message = "该牌数量已达上限，或手牌已满。"
                            return
                        }
                        hand.append(tile)
                        message = "已加入 \(tile)"
                    }
                    HStack {
                        Text("金牌数量")
                        Spacer()
                        Stepper("\(jokerCount)", value: $jokerCount, in: 0...4)
                            .onChange(of: jokerCount) { newValue in
                                if hand.count > 14 - newValue {
                                    hand = Array(hand.prefix(14 - newValue))
                                }
                            }
                    }
                    Text("当前牌数：\(hand.count + jokerCount) / 14")
                        .foregroundStyle(.secondary)
                    Text(hand.map(\.description).joined(separator: "  "))
                        .font(.headline)
                    HStack {
                        Button("撤销一张") { _ = hand.popLast() }
                        Spacer()
                        Button("清空", role: .destructive) { hand.removeAll(); jokerCount = 0 }
                    }
                }

                Section("分析") {
                    Button("分析胡牌") {
                        if MahjongEngine.isWinningHand(hand, jokerCount: jokerCount) {
                            message = "符合标准自摸胡牌牌型（4组面子 + 1对）。"
                        } else {
                            message = "目前不是标准胡牌牌型。"
                        }
                    }
                    Button("分析听牌") {
                        let result = waits
                        message = result.isEmpty ? "目前没有标准听牌结果。" : "听牌：\(result.map(\.description).joined(separator: "、"))"
                    }
                    Text(message)
                        .textSelection(.enabled)
                }

                Section("规则说明") {
                    Text("本版本是基础规则引擎原型：万、筒、条各1–9共108张，另有红中4张作为花牌。红中补花后补摸，不作为金牌。")
                    Text("当前尚未实现完整房规计分、跟臭、特殊胡型及自动识别；分析结果仅供牌型核对，不保证游戏胜率。")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("游金麻将 AI Pro")
        }
    }
}
