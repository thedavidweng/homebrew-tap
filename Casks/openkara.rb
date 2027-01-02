cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.38.0"
  sha256 arm:   "72d05da3c74804c2392cf81f304ea235a5ee704e7b707889e3e92b449b11505e",
         intel: "fdcc1b357cd443845a4f8cadafc241fe7d21d7ecc225bc1e4788ea9d2b69d347"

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
