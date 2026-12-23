cask "dockgo" do
  version "9.0.0"
  sha256 "25e7cf20b199a5d2a1584b75609e25166e7d4cd787defdd9926d11a2e21c724d"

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
