cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.28.2"
  sha256 arm:   "fb950bdd2f09e101c9bb26f779bbb2dc3ccd07bced8fc274710145f56282d533",
         intel: "0c3439c35ad42425c95bb7db840900205c3fdb937c59f136da0d894ec7fd7928"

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
