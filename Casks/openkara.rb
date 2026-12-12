cask "openkara" do
  arch arm: "aarch64", intel: "x64"

  version "0.23.1"
  sha256 arm:   "f17f93163c37670d52764aed84938f3e90a74937c91216fe541d017935a28595",
         intel: "878f74b896accf5d776ce66ca3ee07cf9e78f0c8e91e0b5a782e56657cc8e19b"

  url "https://github.com/thedavidweng/OpenKara/releases/download/v#{version}/OpenKara_#{version}_#{arch}.dmg"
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
