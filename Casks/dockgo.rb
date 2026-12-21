cask "dockgo" do
  version "8.9.0"
  sha256 "13f2a233743b9ad84a2eeec42c8b2baaf4a1a65d176ab3aefbbe530ad63e30d6"

  url "https://github.com/soonxf/DockGo-MAC/releases/download/#{version}/DockGo-#{version}.dmg",
      verified: "github.com/soonxf/DockGo-MAC/"
  name "DockGo"
  desc "Window switcher and Dock preview utility"
  homepage "https://dockgo.cn/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "DockGo.app"

  zap trash: [
    "/Users/Shared/DockGo",
    "~/Library/Application Support/DockGo",
    "~/Library/Caches/DockGo",
    "~/Library/Preferences/com.localized.DockGo.plist",
    "~/Library/Saved Application State/com.localized.DockGo.savedState",
  ]
end
