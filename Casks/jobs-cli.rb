cask "jobs-cli" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.3"
  sha256 arm:          "0e3200ab98dbc4c3ba24a735cdb46d7711de647baca81311b4108510b359f40a",
         intel:        "0e3200ab98dbc4c3ba24a735cdb46d7711de647baca81311b4108510b359f40a",
         arm64_linux:  "75f3e6b0abb396b27938dc4b3d229d09fda2c0a362a0fcafe3043f793d561e8c",
         x86_64_linux: "27e72b200f2a74348db535c64c26306fdd55d41d01e1cb630bfc71fce77468fe"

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
