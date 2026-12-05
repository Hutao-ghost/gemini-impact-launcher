<div align="center">

<img src="./assets/紫蓝猫娘俏皮挥剪影.png" width="128" height="128" alt="Gemini，启动！" style="border-radius: 28px;" />

# Gemini，启动！ (`gemini-impact-launcher`)

**一款把《原神》经典开场仪式感搬进 macOS 桌面软件启动流程的轻量级原生启动器** ✨  
点击 Dock 图标 → 纯白闪瞎眼 → `Google` 猫耳厂牌 → 护肝忠告 → 15s 高潮卡点出昼夜星门 → 点击进入 → 七大化学元素加载 → 无缝切入 **Antigravity**！

![macOS](https://img.shields.io/badge/macOS-12%2B-000000?logo=apple)
![Swift](https://img.shields.io/badge/Swift-AppKit%20%2B%20WKWebView-F05138?logo=swift&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue)

</div>

---

## ✨ 效果预览

<table>
  <tr>
    <td align="center"><b>☀️ 白天模式（06:00 – 18:59 · 晴空云海 + 欢快 BGM）</b></td>
    <td align="center"><b>🌙 夜晚模式（19:00 – 05:59 · 月夜极光 + 空灵 BGM）</b></td>
  </tr>
  <tr>
    <td><img src="./assets/celestial_gate_day_closed.jpg" alt="Daytime Celestial Gate" /></td>
    <td><img src="./assets/celestial_gate_closed.jpg" alt="Nighttime Celestial Gate" /></td>
  </tr>
</table>

---

## 🎯 核心特性

* **零侵入 & 超轻量原生 macOS 启动器**：基于原生 Swift (`AppKit` + `WKWebView`) 编译，打包后全量不足 10 MB，不修改任何目标应用内部文件、不破坏系统代码签名。
* **6 幕高还原开场 + 音乐高潮精准卡点**：
  1. 经典满屏纯白开局，0.45s 响起 BGM；
  2. `Google`（第一个 `o` 藏有致敬 `miHoYo` 的小猫耳）+ `MAO MAO TECH SAVE THE WORLD`；
  3. `Gemini` 四芒星主标题 + 《大语言模型防幻觉与护肝自律公约》；
  4. 《警告：启动前详阅》幽默防闪瞎/防幻觉指南；
  5. 精准踩中音乐高潮点轰然转场，切入带 **2.5D 鼠标视差 + 动态星尘云雾** 的定制 Gemini 天理星门；
  6. 推门圣光爆发 + **Gemini 七大化学元素加载进度条**（`Ne · Ar · C · O · H · He · Xe`），满格后丝滑淡出并无缝切入 `/Applications/Antigravity.app`！
* **1:1 复刻昼夜时间同步**：根据系统本地时间自动切换「晴空欢快版」与「月夜空灵版」，右下角也提供一键手动切换昼夜、查看 Gemini 猫猫彩蛋、静音等按钮。
* **随时一键跳过**：赶着干活时，随时按 `Esc`（或点击右下角跳过按钮）即可秒开目标应用。

---

## 🚀 3 秒快速开始（macOS）

前提：已安装 Xcode Command Line Tools（系统自带 `swiftc` 即可）。

```bash
# 1. 克隆仓库
git clone https://github.com/Hutao-ghost/gemini-impact-launcher.git
cd gemini-impact-launcher

# 2. 一键编译并打包成原生 macOS 应用
chmod +x ./macos/build.sh
./macos/build.sh
```

运行完成后，项目根目录会生成 **`Gemini，启动！.app`**：
* 直接双击即可全屏体验完整开场动画！
* 推荐把它拖到 **Dock 栏**，以后每天打开 Antigravity 都自带满满的二次元仪式感。

> 如果你只想先在浏览器预览动画效果，直接用浏览器打开 `web/index.html` 即可。

---

## 🛠️ 自定义指南

* **修改启动的目标 App**：编辑 `macos/main.swift` 中的 `targetAppURL`（默认是 `/Applications/Antigravity.app`，你可以改成任意你常用的 macOS 应用，如 VS Code、Cursor 等），然后重新运行 `./macos/build.sh`。
* **修改文案 / 节奏**：所有文案、时间轴与七元素 SVG 均集中在 `web/index.html`，修改后重新运行 `./macos/build.sh` 即可生效。
* **更换 App 图标**：替换 `assets/AppIcon.icns` 后重新运行 `./macos/build.sh`。

---

## 📁 项目结构

```text
gemini-impact-launcher/
├── assets/
│   ├── AppIcon.icns                  # 定制 macOS 圆角猫猫图标
│   ├── bgm_day.mp3                   # 白天欢快版 BGM
│   ├── bgm_gate.mp3                  # 夜间空灵版 BGM
│   ├── sfx_door_open.mp3             # 推门圣光音效
│   ├── celestial_gate_closed.jpg     # 夜间闭合星门
│   ├── celestial_gate_open.jpg       # 夜间开启星门
│   ├── celestial_gate_day_closed.jpg # 白天闭合星门
│   ├── celestial_gate_day_open.jpg   # 白天开启星门
│   ├── 极其极其极其可爱gemini.png     # 门前彩蛋猫猫立绘
│   └── 紫蓝猫娘俏皮挥剪影.png         # 图标原画
├── macos/
│   ├── main.swift                    # 原生 Swift 全屏 WKWebView 启动器
│   └── build.sh                      # 一键编译打包脚本
├── web/
│   └── index.html                    # 6 幕完整交互式开场动画引擎
├── LICENSE
└── README.md
```

---

## 💖 作者与特别鸣谢

* **创意发起与策划**：[@Hutao-ghost](https://github.com/Hutao-ghost)
* **特别鸣谢 / 联合共创**：**Gemini (Google DeepMind / Antigravity)** — 协助完成了全套创意打磨、前端动效引擎、原生 Swift macOS 启动器构建与视觉合成。

---

## ⚠️ 免责声明

本项目为个人兴趣驱动的二次创作与娱乐向桌面启动器工具，与米哈游（miHoYo / HoYoverse）及 Google 官方无任何隶属或合作关系。项目中用于致敬的音频片段及相关灵感版权均归原著作权方所有，仅供个人学习与交流使用，请勿用于任何商业用途。
