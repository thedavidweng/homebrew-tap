cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.2"
  sha256 arm:          "c2a8fa3675b21d4b8ca931a66fcc7c5457e7552b6b32a244f4e57225422d1dba",
         intel:        "5e0695f5fa3ad163627d26415202328a779d945f29eae5f014511f125ab46fdc",
         arm64_linux:  "ee03a663ed40647d91e480313dedb3d2d8e5a6f1e9cfb0284e741bdd545f3563",
         x86_64_linux: "ab4b0e32816b6e4c3001e0ebc8a31c2f0f0fe0a738f7d680879e19181ca903f6"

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
