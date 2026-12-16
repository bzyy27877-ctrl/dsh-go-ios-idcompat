# DSH Go 2.0.0 · Apple ID 自签兼容 IPA

把官方 `dsh-go-2.0.0-ios-unsigned.ipa` 改成免费 Apple ID（Personal Team）可自签的版本。

## 改了什么
- 移除 `PlugIns/ShareExtension.appex`（系统分享扩展）
- 移除 `PlugIns/CompanionWidget.appex`（桌面/锁屏小组件、实时活动扩展）
- 清除所有 `_CodeSignature`，交给签名工具完整重签
- 移除 Info.plist 里的 `DSHCompanionAccessGroup`（只给小组件用）

这些扩展依赖 App Group / Keychain Sharing 能力，而免费 Personal Team 通常注册不了这些能力，容易在签名或启动时失败。移除后主程序不再需要它们。

## 会少什么
- 从别的 App「分享到 DSH Go」
- 桌面/锁屏小组件、灵动岛实时活动
- 依赖 App Group 共享目录的 iOS 手机操控自跑端点（读不到会跳过，不会因此崩溃）

主程序、聊天、本机引擎、插件、酒馆、伙伴小屋等保留。

## 怎么签
用 Sideloadly / 爱思助手 / AltStore / SideStore 等，用 Apple ID 自签，Bundle ID 保持 `io.github.ccch1mneyyy.dshgo`，不要勾选扩展。工具会重签 `Frameworks/` 里的全部 framework。免费账号限制：证书 7 天、最多 3 台设备。

## 下载
在当前仓库的 Releases 里下载 `dsh-go-2.0.0-ios-id-compat-unsigned.ipa`。

SHA256：`9ef836e3004ba341742546d91c44711b783f0c3cb033919c2dd96a3e61d24204`

官方原始 IPA SHA256：`5939a808315089fc1c048f65c41f3d489d5f262571b52844a7bcadb4e24ab0cd`

## 注意
- 这是个人自用的改动版，不是官方发布；DSH Go 的名称、标识与素材归原作者所有，请勿商用或冒充官方。
- 未在 iOS 真机上验证。如果自签后仍开屏秒退，请换 1.9.2 对照，并到上游 issue 反馈。
- 复现脚本见 `make-id-sign-compat.sh`。
