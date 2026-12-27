cask "strudel-tui" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.6"
  sha256 arm:   "f779a3fe2c4b8f6be40ce240e8aad04178c1787a644c0f166448774a1c535bdd",
         intel: "ec80eb1237fd35fb25018b8cf28729fc7734d8ffeec692f7fcd7ab8853262469"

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
