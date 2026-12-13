cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.5"
  sha256 arm:          "e22a05506fc2160124120f0c1b927fa202c8c63760efd3e6b0bfbe6a51c88a34",
         intel:        "f14527fcf088e337e313fb5b0211fd67712de94f7ee6c93dc06ba08d25283c5c",
         arm64_linux:  "48d9303efa34a259d0564989684ce2724ff9793e0323898c9bda19dbc035a4cc",
         x86_64_linux: "01707029af427855366413bc9f1dc1d2547dd575441ce95020c100e71dccf1bb"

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
