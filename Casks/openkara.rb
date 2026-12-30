cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.34.2"
  sha256 arm:   "18f3c25ab60e507c7d772b53c016b98c6534e6fe79b3fb24498f5abc8e1c00a3",
         intel: "6eb50d091f97b361cf13fbfe493c9409784f2ade051d6a1cd21428dedf03ab90"

  url "https://github.com/thedavidweng/openkara/releases/download/v#{version}/openkara-#{version}-#{arch}.dmg"
  name "OpenKara"
  desc "Open-source karaoke player"
  homepage "https://github.com/thedavidweng/OpenKara"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "OpenKara.app"
end
