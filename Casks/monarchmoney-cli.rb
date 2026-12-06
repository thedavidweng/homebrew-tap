cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.13.0"
  sha256 arm:          "91bec4f415529f110deda169271e494b538365c61763298219b3528412488ff5",
         intel:        "d06272b00a2d5d9c4d4739997d36dda7197d0b02c1e2fb039ea3478c733cde35",
         arm64_linux:  "134c5c2fa892b71e19b496e793acd545d160049a38c562cfce5419372d5ce4b8",
         x86_64_linux: "00d45303d25aecdefa50f2277c5b7899b8e4cf77aa91f0d330b8a5aaf3ed44a9"

  url "https://github.com/thedavidweng/monarchmoney-cli/releases/download/v#{version}/monarch_#{os}_#{arch}.tar.gz"
  name "monarchmoney-cli"
  desc "Local, agent-friendly CLI for Monarch Money"
  homepage "https://github.com/thedavidweng/monarchmoney-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "monarch"

  zap :not_required
end
