cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.34.1"
  sha256 arm:   "867b3102d77bf4f415aa5eaa26df04462f7d2422bc3158ae39d88f05f7a7fd93",
         intel: "041c2728c79ffdff0e9eb3c27e39afd5d061262048c407c2bef0f0369b2b7284"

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
