cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.37.1"
  sha256 arm:   "f48391ffd534d034f48de54be08380db753bca8fd6ee1c802f60a06488aff15c",
         intel: "b69cdf0637a639e8a261a333f3f55d4528595c3c9709c4a1a1f5b024d8cf1104"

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
