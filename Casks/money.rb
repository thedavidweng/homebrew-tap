cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.0"
  sha256 arm:          "2709b48fdeebed148b3b88b951dc4254e2b8b1fc465dc75c90fbc3761ec676f8",
         intel:        "1f80b44acf9e016aa98779d8fb917e1495a6f1a1a0e00edb355cb1a9cec9e29d",
         arm64_linux:  "bcc23ea5e3cd81d6c22e4c18d4740a83bf3325e00bbd70405bc03fb1fc3c3cfd",
         x86_64_linux: "3eb9fbe0403de85e6065fd11c12eb3ac21b1e2aa275bdbce3cb19761da927dc2"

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
