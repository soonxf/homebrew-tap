cask "dockgo" do
  version "9.3.0"
  sha256 "094ae0543c18f25f475a7f1f228e90ba42803c58282cc34e75e0a91735bba2ba"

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
