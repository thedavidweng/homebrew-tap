cask "strudel-tui" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.4"
  sha256 arm:   "43106180062efdefca2aa777ca7160b7ed96765655dc8bcda783d4784757e05c",
         intel: "50f0d06f7ef86beaebe4b7f893cf697ded90148151214331ffce150a6b12e9f2"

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
