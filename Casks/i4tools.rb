cask "i4tools" do
  arch arm: "arm64", intel: "x64"

  version "9.16.003"
  sha256 arm:   "9a9fd8dcd56ca1bd82bf15aeee37489c3b36540ca2ddae750fa93169feba37ae",
         intel: "4bb6f9c3b80c5223ae90fad46404a46fbbd668845ff81347c1d5333185ecb482"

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
