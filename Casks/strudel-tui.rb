cask "strudel-tui" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.3"
  sha256 arm:   "497c82d5e32b3dd4a4cc16431727514493ed831c95f3d8763cdc61ad3747721a",
         intel: "37839befe0d340713edf0c5486c0898cf608316d50412e214219a53bcc031854"

  url "https://github.com/thedavidweng/strudel-tui/releases/download/v#{version}/strudel-tui-darwin-#{arch}.tar.gz"
  name "Strudel TUI"
  desc "Terminal-based live coding interface for Strudel with AI agent"
  homepage "https://github.com/thedavidweng/strudel-tui"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  binary "strudel-tui"
end
