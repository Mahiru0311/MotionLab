import SwiftUI

/// 8. 折叠 Cell — Ramotion/folding-cell 是 UIKit 老库，不 LINK；
/// 用 SwiftUI 自写折叠展开（rotation3DEffect + 高度 / 透明度动画）。
struct FoldingCellDemo: View {
    struct Row: Identifiable {
        let id = UUID()
        let title: String
        let detail: String
        let color: Color
    }

    private let rows: [Row] = [
        Row(title: "仙逆 · 第 165 集", detail: "王林踏入仙罡大陆，展开新的征程。", color: .blue),
        Row(title: "请回答1988 · 第 12 集", detail: "德善与正焕的青春往事，笑中带泪。", color: .pink),
        Row(title: "星际穿越", detail: "爱是唯一可以穿越时间与空间的事物。", color: .purple),
    ]

    @State private var expandedID: UUID?

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text("点按卡片折叠 / 展开")
                    .font(.headline)
                ForEach(rows) { row in
                    FoldingRow(row: row, expanded: expandedID == row.id) {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.75)) {
                            expandedID = expandedID == row.id ? nil : row.id
                        }
                    }
                }
                Text("折叠用 rotation3DEffect（绕 X 轴翻折）+ 高度与透明度动画实现；原 folding-cell 为 UIKit UITableViewCell，不接入。")
                    .font(.footnote).foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}

private struct FoldingRow: View {
    let row: FoldingCellDemo.Row
    let expanded: Bool
    let onTap: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Button(action: onTap) {
                HStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(row.color.gradient)
                        .frame(width: 44, height: 44)
                        .overlay(Image(systemName: "play.fill").foregroundStyle(.white))
                    Text(row.title).bold().foregroundStyle(.primary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .rotationEffect(.degrees(expanded ? 180 : 0))
                        .foregroundStyle(.secondary)
                }
                .padding()
            }
            .buttonStyle(.plain)

            detailContent
                .rotation3DEffect(
                    .degrees(expanded ? 0 : -75), axis: (x: 1, y: 0, z: 0),
                    anchor: .top, perspective: 0.5)
                .opacity(expanded ? 1 : 0)
                .frame(height: expanded ? nil : 0, alignment: .top)
                .clipped()
        }
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
        .animation(.spring(response: 0.5, dampingFraction: 0.75), value: expanded)
    }

    private var detailContent: some View {
        VStack(alignment: .leading, spacing: 8) {
            Divider()
            Text(row.detail)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            HStack(spacing: 12) {
                Button("播放") {}.buttonStyle(.borderedProminent)
                Button("收藏") {}.buttonStyle(.bordered)
            }
        }
        .padding(.horizontal)
        .padding(.bottom)
    }
}
