cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.35.0"
  sha256 arm:   "b0c6c1ba624ddc76f34045b5843a47307ad37301cf0455f5217fa09b311fd96e",
         intel: "b8c0d619cc177e201117851bb93787efd3561b51ed0c977f2c098d05cb324902"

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
