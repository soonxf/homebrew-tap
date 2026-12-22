cask "dockgo" do
  version "8.10.0"
  sha256 "de9086d10476d73fcbea5191545293331c20d41d13f3c2d7d3101d31b538c29a"

  url "https://dockgo.cn/releases/DockGo-#{version}.dmg"
  name "DockGo"
  desc "Window switcher and Dock preview utility"
  homepage "https://dockgo.cn/"

  livecheck do
    url "https://dockgo.cn/"
    regex(%r{releases/DockGo-(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on macos: :monterey

  app "DockGo.app"

  zap trash: [
    "/Users/Shared/DockGo",
    "~/Library/Application Support/DockGo",
    "~/Library/Caches/DockGo",
    "~/Library/Preferences/com.localized.DockGo.plist",
    "~/Library/Saved Application State/com.localized.DockGo.savedState",
  ]
end
