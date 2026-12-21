cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.28.0"
  sha256 arm:   "a274c8c6344a1cc3dc1e8af3fafc03ced4c4c38c5ec4448683a440889f8f08c8",
         intel: "55ab07acc570a5314e973a68e71ae3bb1e31f20297fbedc06fa4dcaac97a3be5"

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
