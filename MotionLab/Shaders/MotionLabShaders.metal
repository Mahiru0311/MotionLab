// MotionLabShaders.metal
//
// MotionLab 自写 shader（原创，无上游版权归属）。
// 函数名均以 ml 为前缀，避免与抄入的 Posterize / Bloom / ShimmerEffect
// 里的辅助函数重名（同一 target 的 .metal 文件会编进同一个 Metal 库）。

#include <metal_stdlib>
#include <SwiftUI/SwiftUI_Metal.h>
using namespace metal;

float mlHash(float2 p) {
    return fract(sin(dot(p, float2(12.9898, 78.233))) * 43758.5453);
}

// TV Static 风格噪点（colorEffect）：自写，思路参考 metallurgy 同名效果。
[[ stitchable ]] half4 mlStaticNoise(
    float2 position,
    half4 color,
    float time,
    float strength
) {
    float n = mlHash(floor(position * 0.5) + fract(time * 13.0) * 91.7);
    half3 noise = half3(n);
    half3 mixed = mix(color.rgb, noise, half(strength * 0.7));
    return half4(mixed, color.a);
}

// VHS 风格 tracking 条纹 + 噪点（layerEffect）：自写，思路参考 metallurgy 同名效果。
[[ stitchable ]] half4 mlVHS(
    float2 position,
    SwiftUI::Layer layer,
    float time,
    float strength
) {
    float2 p = position;
    float bar = sin(position.y * 0.08 - time * 6.0);
    p.x += bar * strength * 6.0;
    half4 sampled = layer.sample(p);
    float n = mlHash(floor(position) + floor(time * 24.0));
    half3 withNoise = sampled.rgb + half3(n - 0.5) * half(strength * 0.35);
    return half4(withNoise, sampled.a);
}

// 正弦波纹扭曲（layerEffect）：自写。
[[ stitchable ]] half4 mlWave(
    float2 position,
    SwiftUI::Layer layer,
    float time,
    float strength
) {
    float2 p = position;
    p.x += sin(position.y * 0.045 + time * 3.0) * strength * 14.0;
    p.y += cos(position.x * 0.04 + time * 2.0) * strength * 8.0;
    return layer.sample(p);
}

// RGB 通道分离色散（layerEffect）：自写，思路参考 SwiftMotion 的 Chromatic。
[[ stitchable ]] half4 mlChromatic(
    float2 position,
    SwiftUI::Layer layer,
    float strength
) {
    float offset = strength * 10.0;
    float r = layer.sample(position + float2(offset, 0.0)).r;
    float g = layer.sample(position).g;
    float b = layer.sample(position + float2(-offset, 0.0)).b;
    float a = layer.sample(position).a;
    return half4(r, g, b, a);
}

// 噪点溶解（colorEffect）：自写，思路参考 SwiftMotion 的 NoiseDissolve。
[[ stitchable ]] half4 mlDissolve(
    float2 position,
    half4 color,
    float threshold
) {
    float n = mlHash(floor(position * 0.35));
    float t = clamp(threshold, 0.0, 1.0);
    float keep = smoothstep(t - 0.12, t + 0.02, n);
    return half4(color.rgb, color.a * half(keep));
}

// 半调圆点印刷（colorEffect）：自写，思路参考 SwiftMotion 的 Halftone。
[[ stitchable ]] half4 mlHalftone(
    float2 position,
    half4 color,
    float dotSize
) {
    float cell = max(dotSize * 28.0, 6.0);
    float2 grid = floor(position / cell);
    float2 centre = (grid + 0.5) * cell;
    float dist = distance(position, centre);
    float luminance = 0.299 * color.r + 0.587 * color.g + 0.114 * color.b;
    float radius = cell * 0.5 * (1.0 - luminance);
    float inside = 1.0 - smoothstep(radius - 1.0, radius + 1.0, dist);
    half3 halftone = mix(half3(1.0), color.rgb, half(inside));
    return half4(halftone, color.a);
}
