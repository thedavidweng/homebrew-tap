cask "money" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.4"
  sha256 arm:          "845000e5e01dbf1a1bdcf0e472946af147e8805855a85ccdba5611afd66c7e2e",
         intel:        "cc9d6363830ef480eb5920ba3f2b177922473bf151083d8da8210cfb2794f003",
         arm64_linux:  "8769da45e299f5cbfc47805e8aed7cc00b3b98b514e291fa0ec1068d4bad253f",
         x86_64_linux: "7c6aa690e01fbfe74b7d8d74ae776fc1eaed25eba7a05c2917ef93607eef1fb2"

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
