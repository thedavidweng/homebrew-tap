cask "openkara" do
  arch arm: "arm64", intel: "amd64"

  version "0.25.0"
  sha256 arm:   "a3ca42c6fd14c6882e0f7bed315fc39b8798d6972670e31865c42bd9d90db4de",
         intel: "8a57f5befa4152478901cb0a5c66dfe4ae71255dc7dfc8d65ed07645aeae39e1"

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
