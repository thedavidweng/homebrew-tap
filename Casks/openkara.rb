cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.36.0"
  sha256 arm:   "e83b038ee9338eeea99ba53aacd2639547f7098e6c8b62fa351aed3765510c76",
         intel: "2c03e5b4fa37ad62e37e94e4a5961e8b0a1f4b3c73fa48f86c3f3f6a579ec948"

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
