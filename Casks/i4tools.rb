cask "i4tools" do
  arch arm: "arm64", intel: "x64"

  version "9.13.005"
  sha256 arm:   "fcdfb8a1db0cc08b8491a2fb4a592aeb8da0477a79826c2410a273d9d7d27b27",
         intel: "58aa51394c683c50f9d0ab83ae7006eecf2dd8add4339ca07abd75e8bf629915"

  url "https://d-updater.i4.cn/i4tools9/download/macos/#{arch}/i4Tools_v#{version}_#{arch}.dmg"
  name "爱思助手"
  name "i4Tools"
  desc "iOS device management tool"
  homepage "https://www.i4.cn/"

  livecheck do
    url "https://url.i4.cn/FFRBr2aa"
    strategy :header_match do |headers|
      headers["location"]&.match(/i4Tools[._-]v?(\d+(?:\.\d+)+)/i)&.[](1)
    end
  end

  depends_on :macos

  pkg "i4tools_#{arch}.pkg"

  uninstall pkgutil: "cn.i4Tools.mac"

  zap trash: [
    "~/Library/Caches/cn.i4Tools.mac",
    "~/Library/Preferences/cn.i4Tools.mac.plist",
    "~/Library/Saved Application State/cn.i4Tools.mac.savedState",
  ]
end
