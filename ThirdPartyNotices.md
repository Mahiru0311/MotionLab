# ThirdPartyNotices

MotionLab 参考与使用的第三方项目。GPL / LGPL 代码一律未使用。
无 license 的来源只借思路重写，未复制代码。

## SPM 直接接入（LINK）

- **HexGrid** — https://github.com/ksemianov/HexGrid — MIT
  （蜂窝布局，演示 16）
- **SwiftUICardStack** (dadalar/SwiftUI-CardStackView) — https://github.com/dadalar/SwiftUI-CardStackView — MIT
  （卡片堆叠，演示 4）
- **Vortex** (twostraws) — https://github.com/twostraws/Vortex — MIT
  （粒子系统，演示 7）
- **lottie-ios** (airbnb) — https://github.com/airbnb/lottie-ios — Apache-2.0
  （Lottie 动画，演示 11；依赖 airbnb/swift，Apache-2.0）
- **SwiftUI-iOS26-Showcase** (muhittincamdali) — https://github.com/muhittincamdali/SwiftUI-iOS26-Showcase — MIT
  （iOS 26 新 API，演示 15）

## 按 license 抄入的单文件（保留原版权声明）

- `MotionLab/Shaders/Posterize.metal` — 原文件来自 raphaelsalaja/metallurgy
  (https://github.com/raphaelsalaja/metallurgy)，MIT License，
  Copyright (c) 2023 Raphael S。文件头已注明来源。
- `MotionLab/Shaders/Bloom.metal` — 同上，来自 metallurgy，MIT，
  Copyright (c) 2023 Raphael S。
- `MotionLab/Shaders/ShimmerEffect.metal` — 原文件来自 ajagatobby/SwiftMotion
  (https://github.com/ajagatobby/SwiftMotion)，MIT License，
  Copyright (c) 2026 Ajaga。文件头已注明来源。

## 借思路重写（未复制代码）

- **islandcn** (opencoredev/islandcn) — MIT，React/TypeScript 项目，只能借
  状态机（idle / compact / split / expanded）与弹簧思路；演示 1 全部 SwiftUI 自写。
- **awesome-liquid-glass** (GetStream) — 无 license，只看效果，
  用 iOS 26 原生 `glassEffect` 自写；演示 2。
- **SwiftMotion** (ajagatobby) — MIT；文字特效、趣味按钮、3D/视差的思路来源，
  除上面注明的 ShimmerEffect.metal 外未逐行复制；演示 3、12、14。
  注意：Burn 在 SwiftMotion 里，不在 metallurgy 里。
- **open-swiftui-animations** (amosgyamfi) — Unlicense；Symbol Effects /
  KeyframeAnimator / PhaseAnimator / SlideWith3DYRotation 的思路来源；
  演示 3、14。
- **shubham0812/swiftui-animations** — Apache-2.0；Cards Swap、Auto Scroller、
  YinYang-Toggle 的思路来源；演示 4、5、12。
- **metallurgy** (raphaelsalaja) — MIT；除上面注明的 Posterize / Bloom 原文件外，
  TV Static / VHS 为自写 shader。注意：该仓库只有 21 个 shader，
  根本没有 Burn / Ripple / Aurora；触摸辉光边框是
  uvolchyk.me 那篇教程的思路（无 license，只借思路，未采用）。
- **DesignCode 交互粒子卡片课程** — 付费课程，无公开代码，只借
  “卡片 + 粒子跟随交互”思路；粒子系统走 Vortex；演示 7。
- **fluid-interfaces** (nathangitter, WWDC18) — Apache-2.0；只借设计原则
  （弹簧、橡皮筋、动量、加速暂停）；演示 9。
- **Ramotion/folding-cell、shoheiyokoyama/Gemini、HeroTransitions/Hero、
  Juanpe/SkeletonView** — 均为 UIKit 老库，原库不接入，效果用 SwiftUI
  原生重做；演示 8、9、10、13。

## 动画资产

- `MotionLab/Resources/9squares_AlBoardman.json` — 来自 lottie-ios 仓库自带
  示例（Tests/Samples/9squares_AlBoardman.json），Apache-2.0，
  作者 Al Boardman。演示 11 使用。

## 未采用（SKIP）

- WatchSpringboard-Prototype（2014 Obj-C 废弃原型）— 演示 16 改走 HexGrid。
- barisozgenn/DynamicIsland（无 license）、gadirom/Art-in-Swift
  （README 徽章称 MIT 但仓库无 LICENSE 文件）— 不用。
