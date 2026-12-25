cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.29.0"
  sha256 arm:   "1db03fcb3a97dbcbd7dc22a65eef0a503401792f59ff59c90248a9cb46451bc1",
         intel: "fce771ba54d115bb23f69c6f0856771a5b9f4d67c1a96fcc2191820c399c0938"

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
