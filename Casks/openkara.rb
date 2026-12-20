cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.27.0"
  sha256 arm:   "8dc570bcb274ce6010e37e1d2d72bcaea390bee0068bf3ce60b7089588baf344",
         intel: "9873ea6d5a62e6b9f41c685507db72ab5971a02b300cf60d1c42617aff2be4c5"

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
