cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.6"
  sha256 arm:          "cbc1664331a89ead69f057e1a87a8a7547a7fe07cf3d2a9e63548061cfaaec58",
         intel:        "674dfd43919bb4d53344cd94299a6cb331d91c615979a11e47b729d9b7b08d6d",
         arm64_linux:  "974a6d4001a612d3c58fb61e0a186214d6c17ca67d72eb740cb91fafbe54d1ea",
         x86_64_linux: "c703612e571d2b7015131b991e31780b26288ae3b8f79fb7cda37de68b788657"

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
