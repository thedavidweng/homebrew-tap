cask "jobs-cli" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.4"
  sha256 arm:          "90b7e80b2a4aa2c7edcfc51addff828ea7d52376bd887b6026330929d8e8ba84",
         intel:        "90b7e80b2a4aa2c7edcfc51addff828ea7d52376bd887b6026330929d8e8ba84",
         arm64_linux:  "af4ed8575fce402b4343538093b5f34fb250a3b02c3ca2c667b4ec3e53b81729",
         x86_64_linux: "d0057e045c8be8b30aa5fd0b138cad1886565dcc14532f9b9f50ba63670e3834"

  on_macos do
    url "https://github.com/thedavidweng/jobs-cli/releases/download/v#{version}/jobs-cli_darwin_universal.tar.gz"
  end
  on_linux do
    url "https://github.com/thedavidweng/jobs-cli/releases/download/v#{version}/jobs-cli_linux_#{arch}.tar.gz"
  end

  name "jobs-cli"
  desc "Agent-friendly CLI for job discovery and applications"
  homepage "https://github.com/thedavidweng/jobs-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "jobs-cli"

  zap :not_required
end
