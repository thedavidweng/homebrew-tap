cask "monarchmoney-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  version "0.12.4"
  sha256 arm:          "5f633c8573ecf2f5301404f634ed8409c4566864d2fbab7b9f417ec81410632e",
         intel:        "3be80aa8969b78e7cfddd722c559c7615d81545761aebb79f3acc9167adeb5e9",
         arm64_linux:  "e0ef539ed0b81ca1cb2547f8750352a593b4154852b984086623f31fdba402f4",
         x86_64_linux: "50f26247ef51cf7df697b10774dd5330bc7ae1d9d72a89ee2bce98015259c5ee"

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
