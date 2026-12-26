cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.30.1"
  sha256 arm:   "f8169ee83386d9e43924bff24661a2265974c59fae130ab3ab38b9982fd8ab3b",
         intel: "d14e7cbcc03c27153274d78efc5772ab4e3d1efcfe0342f3f0aa0f3672a28044"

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
