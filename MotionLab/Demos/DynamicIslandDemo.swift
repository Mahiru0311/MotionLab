import SwiftUI

/// 1. 灵动岛变形 — SwiftUI 原生重写，不接原库。
/// 借 islandcn (opencoredev/islandcn, MIT, React/TypeScript) 的状态机思路：
/// idle / compact / split / expanded 四种呈现 + 弹簧参数，代码全部自写。
struct DynamicIslandDemo: View {
    enum IslandState: String, CaseIterable {
        case idle, music, call, timer, charging
    }

    @State private var state: IslandState = .idle
    @State private var expanded = false
    @State private var progress: Double = 0.35

    var body: some View {
        VStack(spacing: 24) {
            // The island itself.
            ZStack {
                RoundedRectangle(cornerRadius: islandCornerRadius, style: .continuous)
                    .fill(.black)
                    .frame(width: islandWidth, height: islandHeight)
                    .animation(.spring(response: 0.45, dampingFraction: 0.72), value: state)
                    .animation(.spring(response: 0.45, dampingFraction: 0.72), value: expanded)
                islandContent
                    .animation(.spring(response: 0.45, dampingFraction: 0.72), value: state)
                    .animation(.spring(response: 0.45, dampingFraction: 0.72), value: expanded)
            }
            .onTapGesture { if state != .idle { expanded.toggle() } }

            Picker("状态", selection: $state) {
                ForEach(IslandState.allCases, id: \.self) { s in
                    Text(label(for: s)).tag(s)
                }
            }
            .pickerStyle(.segmented)
            .onChange(of: state) { expanded = false }

            if state == .music || state == .timer {
                Slider(value: $progress, in: 0...1) { Text("进度") }
            }

            Text(hint)
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            Spacer()
        }
        .padding()
    }

    private var islandWidth: CGFloat {
        switch state {
        case .idle: return 126
        case .music, .call, .timer, .charging: return expanded ? 340 : 200
        }
    }

    private var islandHeight: CGFloat {
        switch state {
        case .idle: return 37
        case .music, .call, .timer, .charging: return expanded ? 180 : 37
        }
    }

    private var islandCornerRadius: CGFloat {
        expanded ? 36 : 19
    }

    @ViewBuilder
    private var islandContent: some View {
        switch state {
        case .idle:
            EmptyView()
        case .music:
            if expanded {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "music.note")
                            .foregroundStyle(.pink)
                        Text("正在播放 · 晴天").foregroundStyle(.white).font(.headline)
                        Spacer()
                        Image(systemName: "waveform").foregroundStyle(.white)
                    }
                    ProgressView(value: progress).tint(.pink)
                    HStack(spacing: 28) {
                        Image(systemName: "backward.fill")
                        Image(systemName: "pause.fill").font(.title2)
                        Image(systemName: "forward.fill")
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                }
                .padding(20)
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "music.note").foregroundStyle(.pink)
                    Text("晴天").foregroundStyle(.white).font(.caption).bold()
                    Spacer()
                    Image(systemName: "waveform").foregroundStyle(.white).font(.caption)
                }
                .padding(.horizontal, 14)
            }
        case .call:
            if expanded {
                VStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.largeTitle).foregroundStyle(.green)
                    Text("来电 · 水饺").foregroundStyle(.white).font(.headline)
                    HStack(spacing: 40) {
                        Image(systemName: "phone.down.fill")
                            .foregroundStyle(.white)
                            .padding(12).background(.red, in: Circle())
                        Image(systemName: "phone.fill")
                            .foregroundStyle(.white)
                            .padding(12).background(.green, in: Circle())
                    }
                }
                .padding(16)
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "phone.fill").foregroundStyle(.green)
                    Text("00:42").foregroundStyle(.white).font(.caption).bold()
                    Spacer()
                    Image(systemName: "waveform").foregroundStyle(.green).font(.caption)
                }
                .padding(.horizontal, 14)
            }
        case .timer:
            if expanded {
                VStack(spacing: 8) {
                    Text("计时器").foregroundStyle(.white).font(.headline)
                    Text(formattedTime).foregroundStyle(.orange)
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                        .contentTransition(.numericText())
                    ProgressView(value: progress).tint(.orange)
                }
                .padding(16)
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "timer").foregroundStyle(.orange)
                    Text(formattedTime).foregroundStyle(.white).font(.caption).bold()
                    Spacer()
                }
                .padding(.horizontal, 14)
            }
        case .charging:
            if expanded {
                VStack(spacing: 8) {
                    Image(systemName: "bolt.fill").foregroundStyle(.green).font(.title)
                    Text("正在充电").foregroundStyle(.white).font(.headline)
                    Text("82% · 约 20 分钟充满").foregroundStyle(.secondary).font(.subheadline)
                }
                .padding(16)
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "bolt.fill").foregroundStyle(.green)
                    Text("82%").foregroundStyle(.white).font(.caption).bold()
                    Spacer()
                }
                .padding(.horizontal, 14)
            }
        }
    }

    private var formattedTime: String {
        let total = Int(progress * 600)
        return String(format: "%02d:%02d", total / 60, total % 60)
    }

    private func label(for state: IslandState) -> String {
        switch state {
        case .idle: return "待机"
        case .music: return "音乐"
        case .call: return "来电"
        case .timer: return "计时"
        case .charging: return "充电"
        }
    }

    private var hint: String {
        "点按灵动岛可在紧凑 / 展开之间切换；状态机 idle / compact / expanded 参考 islandcn 的四态模型，弹簧逐帧对照真机岛拟合的思路，全部用 SwiftUI 自写。"
    }
}
