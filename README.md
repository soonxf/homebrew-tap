# homebrew-tap

[DockGo](https://dockgo.cn/) 的 Homebrew tap（第三方 tap，非 Homebrew 官方仓库）。

## 安装

```bash
brew tap soonxf/tap
brew install --cask dockgo
```

或者一行安装：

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

- 本仓库只存放 cask 定义，DockGo 本体从 [soonxf/DockGo-MAC](https://github.com/soonxf/DockGo-MAC/releases) 的 Release 下载。
- 安装包由 Developer ID 签名并已通过 Apple 公证，首次打开无需手动放行。
- 系统要求：macOS 12 Monterey 及以上，支持 Apple Silicon 与 Intel。
