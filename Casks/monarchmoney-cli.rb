cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.14.0"
  sha256 arm:          "24c9dd5487fb344b6a1bf879ac5a80b7e7aa6adbada0db7cf1467a14eb0ec99a",
         intel:        "8b3dbc7e8e44a80455406d51656e1f1df1acb4e9178a8e533c7c0cadbf799b34",
         arm64_linux:  "747078bbb690684834be12e81c5f7a5606c71b84cef40fba64913da7ec542a73",
         x86_64_linux: "5705afeaaa7b22c90aeb61bb5bf61d96842676923f30b00f503f4a058b0a6f58"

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
