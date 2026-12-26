cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.1"
  sha256 arm:          "59bfe8be5d646f60e5e98ede547d053f73a40a6be9fa90a752a452af9d2b40fe",
         intel:        "f57684a712c5729a48c086b2af816b5e253acd49caf3f3e703ff1249d9c0bd7c",
         arm64_linux:  "17bd3355d717dbc3487341f2bbb306c46791a9efe9b6806e7dcbeeab0b00d8b2",
         x86_64_linux: "347e75f8b8b67184fb024db0f826771cbf9da6b67da23f911eb693c0a027a5d0"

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
