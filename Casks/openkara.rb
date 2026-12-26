cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.31.0"
  sha256 arm:   "13379b3c72b22e2ce47a97d902492f4f62d88fd366eba7e50546b0dab8624cc1",
         intel: "1a3df84446c22ce49092371eed5724ce53ca5bc2e7545e662ec025d457a32cf0"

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
