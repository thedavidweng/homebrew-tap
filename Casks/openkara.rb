cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.35.1"
  sha256 arm:   "cf3d31acb3ac49e48056afbdec27c85da8e5ddcd9f5070000c0ccceb9b2ba216",
         intel: "3d23a14c478b1ff23629b06c87be7db1de4bf390c5551152bb79361e1985309b"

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
