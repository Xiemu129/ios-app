# IOSApp

一个 SwiftUI iOS App，由 GitHub Actions 自动构建。

## 构建

每次推送到 `main` 分支，GitHub Actions 会在 macOS 机器上：

1. 用 XcodeGen 根据 `project.yml` 生成 Xcode 工程
2. 用 `xcodebuild` 编译（未签名）
3. 打包成 `IOSApp-unsigned.ipa` 并上传为 Artifact

在仓库的 **Actions** 页面打开最近一次运行，即可下载 IPA。
未签名 IPA 需要用自签工具（如 AltStore、SideStore）签名后才能安装到真机。

## 本地开发

```bash
brew install xcodegen
xcodegen generate
open IOSApp.xcodeproj
```
