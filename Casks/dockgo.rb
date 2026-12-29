cask "dockgo" do
  version "10.0.0"
  sha256 "8e38e8c699b611d55839c0745bb87bc9d6ce5647fbdd590ae5dcdb62cea18e79"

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
