cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.33.0"
  sha256 arm:   "3706689fb040f48ca2dc6bd87ac6adc1478b2b99ce3da3d9b06f5b890b66629e",
         intel: "02a14d2720e494236bacf6ca82780a93d210705ffdca15b3d7e9ef52c1095c1c"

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
