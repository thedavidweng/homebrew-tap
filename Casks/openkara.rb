cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.29.1"
  sha256 arm:   "caa74e8333446aa8ed08ac1e60da83db210cfadb78595f22f3c230911e027328",
         intel: "4e29e56f80b749bfe76debdda7a2d2b85ec4fc95aca6bf575dba4daa15eb6775"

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
