cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.26.0"
  sha256 arm:   "28157659111c0450b91c8a57b3c903e7c2bacda56b6a7211056cc78b45c33a9c",
         intel: "5c5ecb94085f2e473573d63239194d21c8e258f028e8aef9a31473c8d0dd11af"

  url "https://github.com/thedavidweng/openkara/releases/download/v#{version}/openkara-#{version}-#{arch}.dmg"
  name "OpenKara"
  desc "Open-source karaoke player"
  homepage "https://github.com/thedavidweng/OpenKara"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "OpenKara.app"
end
