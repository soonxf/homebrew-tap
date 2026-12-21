# homebrew-tap

[DockGo](https://dockgo.cn/) 的 Homebrew tap（第三方 tap，非 Homebrew 官方仓库）。

## 安装

```bash
brew tap soonxf/tap
brew trust soonxf/tap        # Homebrew 7 起第三方 tap 需先信任
brew install --cask dockgo
```

或者一行安装（首次会因未信任被拒绝，按提示执行上面的 `brew trust` 后重试）：

```bash
brew install --cask soonxf/tap/dockgo
```

## 升级

```bash
brew upgrade --cask dockgo
```

## 卸载

```bash
brew uninstall --cask dockgo
```

连带配置、缓存一起清理：

```bash
brew uninstall --zap --cask dockgo
```

## 说明

- 本仓库只存放 cask 定义，DockGo 本体从官网 `https://dockgo.cn/releases/` 下载，校验和写死在 cask 中。
- 安装包由 Developer ID 签名并已通过 Apple 公证（stapled），首次打开无需手动放行。
- 系统要求：macOS 12 Monterey 及以上，Universal 二进制（Apple Silicon / Intel）。
- 版本检测（`brew livecheck`）解析官网首页的 DMG 下载链接，发新版后无需改 livecheck 配置。
