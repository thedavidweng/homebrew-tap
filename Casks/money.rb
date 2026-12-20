cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.0"
  sha256 arm:          "abf3ca4adce87cf1598cb6c28face5d0140c2d69e04434119961de0e0845d549",
         intel:        "66d1185c2a3d2d7d87a3c55a4111200764faa0df57a380d54e59843c51c19e46",
         arm64_linux:  "06ab528827702a286846ee456931690c3966d31c4c8be4d8685727e285f49d2c",
         x86_64_linux: "95e0833b50db5f08db801dbaceb2cf9c8c5f393dabea5b25d2909818123bbf18"

  url "https://github.com/thedavidweng/money/releases/download/v#{version}/money_#{version}_#{os}_#{arch}.tar.gz"
  name "money"
  desc "Local-first personal finance backend for agents and power users"
  homepage "https://github.com/thedavidweng/money"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "money"

  zap :not_required
end
