cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.14.2"
  sha256 arm:          "47897d2fb566cedd8057da03c35bbd83f243de7d8fe148b101d5458298052dcd",
         intel:        "c1c0c342d2187781d6229c526b3cadfb4faac50fdca0e2efd2e2005c239428e6",
         arm64_linux:  "3283aa14c04cf9faef0a091d847848d42749cecfa085b4981a8cbd6bbceca97d",
         x86_64_linux: "6f26b52aa92822949361a7a120d4f66fddf3a0917e913e7230ab97b0aeaee308"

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
