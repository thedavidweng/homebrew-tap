cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.14.1"
  sha256 arm:          "28d0b5a77538ddee5321fac5cc317904d90fd7e25d6f854cdc1a2a5ea3b32c91",
         intel:        "a4efff3cbdcce799be17554d7b3193435737cdaea1ca69c0c159cd8ed3366035",
         arm64_linux:  "2af902bcf26dcc5b76f9e4979d7819e76e03d1f935feb64b9a56a392e487f286",
         x86_64_linux: "e6d73fae0a2e629aaa0bd466297edba95859bcc9f71f088327d5494d7389e199"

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
