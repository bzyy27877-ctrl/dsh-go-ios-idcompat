# DSH Go 2.0.0 · Apple ID 签兼容版（未签名 IPA）

文件：`dsh-go-2.0.0-ios-id-compat-unsigned.ipa`
来源：GitHub Release v2.0.0 的 `dsh-go-2.0.0-ios-unsigned.ipa`

## 改了什么
- 移除 `PlugIns/ShareExtension.appex`（系统分享扩展）
- 移除 `PlugIns/CompanionWidget.appex`（桌面/锁屏小组件、实时活动扩展）
- 移除所有 `_CodeSignature`，交给签名工具完整重签
- 移除 Info.plist 里的 `DSHCompanionAccessGroup`（只给小组件用）

这两个扩展依赖 App Group / Keychain Sharing 能力，免费 Apple ID（Personal Team）通常注册不了，容易在签名或启动时崩。删掉后主程序不再要求这些能力，可以只用 Apple ID 自签。

## 会少什么
- 从别的 App「分享到 DSH Go」没了
- 桌面/锁屏小组件、灵动岛实时活动没了
- 依赖 App Group 共享目录的 iOS 手机操控自跑读端点不可用（读不到就跳过，不会启动崩溃）
- 主程序、聊天、本机引擎、插件、酒馆、伙伴小屋等都在

## 怎么签
用 Sideloadly / 爱思助手 / AltStore / SideStore 等，用 Apple ID 自签，保持 Bundle ID `io.github.ccch1mneyyy.dshgo`，不要勾选扩展。
免费账号限制：证书 7 天、最多 3 台设备。工具会重签 `Frameworks/` 里的 framework，别漏。

## 校验
SHA256：`9ef836e3004ba341742546d91c44711b783f0c3cb033919c2dd96a3e61d24204`

## 注意
这是改过的 IP（个人使用），不是原版；如果自签后仍开屏秒退，那基本不是 App Group 导致的，请换 1.9.2 对照并在项目 issue 反馈。
