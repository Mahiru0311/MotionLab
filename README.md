# MotionLab

独立 iOS 动效选片应用：首页是画廊列表，16 项每项一行（名字 + 一句话说明），
点进去是全屏独立演示；每项可独立跑、互不依赖。

- 全新 SwiftUI 应用，从零写，不是 fork。
- iOS 底线 26.0，Xcode 26，只用 SPM。
- 包名 `com.motion.lab`，版本 0.1.0（build 号 = commit count）。
- IPA 不签名，走 TrollStore / AltStore 安装。

## 16 项

| # | 演示 | 落地方式 |
|---|---|---|
| 1 | 灵动岛变形 | SwiftUI 自写（借 islandcn 状态机与弹簧思路） |
| 2 | 液态玻璃 | iOS 26 原生 glassEffect |
| 3 | 文字特效 | SwiftUI 原生 + 自写 shader（参考 SwiftMotion / open-swiftui-animations） |
| 4 | 卡片堆叠 | LINK SwiftUICardStack + 自写 Cards Swap |
| 5 | 钱包卡自动滚动 | 自写（参考 shubham0812 Auto Scroller） |
| 6 | Metal Shader | metallurgy Posterize / Bloom 原文件 + 自写 shader |
| 7 | 交互粒子卡片 | LINK Vortex |
| 8 | 折叠 Cell | SwiftUI 自写（rotation3DEffect + 高度 / 透明度） |
| 9 | 滚动驱动动画 | SwiftUI 自写（WWDC18 流畅界面原则） |
| 10 | 共享元素转场 | SwiftUI 原生 matchedGeometryEffect |
| 11 | Lottie 动画 | LINK lottie-ios |
| 12 | 趣味按钮与阴阳开关 | 自写（参考 SwiftMotion / shubham0812 YinYang-Toggle） |
| 13 | 骨架屏 / Shimmer | 原生 redacted + SwiftMotion ShimmerEffect.metal 原文件 |
| 14 | 3D 翻转与视差 | 自写（参考 open-swiftui-animations / SwiftMotion） |
| 15 | iOS 26 新 API | LINK SwiftUI-iOS26-Showcase |
| 16 | 蜂窝布局 | LINK HexGrid |

## 参考来源

完整清单与 license 见 [ThirdPartyNotices.md](ThirdPartyNotices.md)。
GPL / LGPL 代码一律不碰；无 license 的来源只能借思路重写；
抄入的单文件保留原版权声明。

## 构建

```sh
# 测试（iOS Simulator）
xcodebuild test -project MotionLab.xcodeproj -scheme MotionLab \
  -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest'

# 未签名 IPA（Release）
xcodebuild -project MotionLab.xcodeproj -scheme MotionLab \
  -configuration Release -destination 'generic/platform=iOS' \
  CODE_SIGNING_ALLOWED=NO
```

CI（`.github/workflows/ci.yml`）与 IPA（`.github/workflows/ios-ipa.yml`）
均跑在 `macos-26-intel` 上。
