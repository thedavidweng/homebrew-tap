cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.13.1"
  sha256 arm:          "dbbc303c7912beb2e1d5546ffdbf6d7070d895e174bbcbd24d0ee509e28bf1ba",
         intel:        "79fc4144feff441d98e90782ff66f9cf400ffcb2775b0be3388af9dad1151136",
         arm64_linux:  "f7cee39477a3b16acc242fce43e12197c1fc9f455163f1c35eb17002ae162f0a",
         x86_64_linux: "c27e3cb11eeb319c5d26307deec046502f95185ecd3f13af1d0e05fb97c1a912"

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
