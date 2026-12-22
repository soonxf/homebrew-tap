# homebrew-tap

[DockGo](https://dockgo.cn/) 的 Homebrew tap（第三方 tap，非 Homebrew 官方仓库）。

## 安装

GitHub 源（一行命令）：

```bash
brew install --cask soonxf/tap/dockgo
```

Homebrew 会自动 tap 本仓库并信任这个显式指定的 cask，无需手动 `brew trust`。

Gitee 镜像（GitHub 访问受限时）：

```bash
brew tap soonxf/tap https://gitee.com/SOONXFGetee/homebrew-tap.git
brew install --cask soonxf/tap/dockgo
```

一行命令的自动 tap 只认 GitHub，镜像源必须先显式 tap；tap 时指定的地址会被记住，后续更新 / 升级同走该源。

等价的分步写法（想先信任整个 tap 时用）：

```bash
brew tap soonxf/tap
brew trust soonxf/tap
brew install --cask dockgo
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
