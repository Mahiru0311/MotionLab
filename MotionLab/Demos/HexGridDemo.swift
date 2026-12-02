import SwiftUI
import HexGrid

/// 16. 蜂窝布局 — LINK ksemianov/HexGrid (MIT, SPM)，纯 SwiftUI Layout 协议。
/// WatchSpringboard-Prototype 是 2014 Obj-C 废弃原型，SKIP，不用。
struct HexGridDemo: View {
    struct Cell: Identifiable, OffsetCoordinateProviding {
        let id = UUID()
        let row: Int
        let col: Int
        let label: String
        let color: Color

        var offsetCoordinate: OffsetCoordinate {
            OffsetCoordinate(row: row, col: col)
        }
    }

    private let cells: [Cell] = {
        var result: [Cell] = []
        let labels = ["🎵", "🎬", "📚", "🎮", "📷", "🗺️", "💬", "⭐", "🔥", "🌙", "☀️", "🎨"]
        let colors: [Color] = [.blue, .pink, .orange, .purple, .teal, .green,
                               .indigo, .red, .yellow, .cyan, .mint, .brown]
        var i = 0
        for row in 0..<4 {
            for col in 0..<3 {
                result.append(Cell(row: row, col: col,
                                  label: labels[i % labels.count],
                                  color: colors[i % colors.count]))
                i += 1
            }
        }
        return result
    }()

    @State private var selectedID: UUID?

    var body: some View {
        VStack(spacing: 20) {
            HexGrid(cells, id: \.id, spacing: 6) { cell in
                ZStack {
                    Rectangle().fill(cell.color.gradient)
                    Text(cell.label).font(.title2)
                }
                .frame(width: 96, height: 96)
                .scaleEffect(selectedID == cell.id ? 1.12 : 1.0)
                .animation(.spring(response: 0.35, dampingFraction: 0.6),
                           value: selectedID)
                .onTapGesture {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                        selectedID = selectedID == cell.id ? nil : cell.id
                    }
                }
            }
            .padding(.horizontal, 8)

            Text(selectedID.flatMap { id in cells.first(where: { $0.id == id }) }
                .map { "已选：\($0.label)（\($0.row) 行 \($0.col) 列）" } ?? "点按蜂窝格子缩放聚焦")
                .font(.subheadline).foregroundStyle(.secondary)
            Text("蜂窝排布：HexGrid（ksemianov，MIT）。2014 年的 WatchSpringboard 原型已废弃，不用。")
                .font(.footnote).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
        }
        .padding()
    }
}
