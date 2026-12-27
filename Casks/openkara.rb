cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.32.1"
  sha256 arm:   "85dc5360b3c191c5e69c954aa7d4553b91da9e3c4170332b736f36e3114f7426",
         intel: "3523b4987d861409d551a388943476dde9540fb0f4f3979937d3017d3363fbec"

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
