cask "strudel-tui" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.5"
  sha256 arm:   "8b61c5d188649fbfe5836fe3162a241d716d4c1a1924cbee47203af9a8d15dab",
         intel: "6d5cdd260890aaea15e4cef119ba3f7600d0018744c2905dae972d1195644544"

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
