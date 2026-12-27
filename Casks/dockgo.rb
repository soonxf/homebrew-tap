cask "dockgo" do
  version "9.2.0"
  sha256 "f29b01c622d0ec2d2d7cb1a26888d62fe38e7ffcbf9adba1c7beda96920fbdd8"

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
