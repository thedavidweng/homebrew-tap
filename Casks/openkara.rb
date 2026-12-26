cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.32.0"
  sha256 arm:   "a58b9e8ad88014dff2ec1907fdb03c5331b407898c39d7014cb7808e753d27f2",
         intel: "9702141133a489e7023f68a1aa0a61de608a876b09f87151aa3fc08a5c2e7921"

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
