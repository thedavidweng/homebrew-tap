cask "flickr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.3.8"
  sha256 arm:          "d8efb0e01a0297309df8b03fd1b6796102e386c8314a7ee3fdf6f0e87ab27400",
         intel:        "7d867d165a0b4cd69795f7104a0c34e9da9911ce28cbe07d44228580abf04803",
         arm64_linux:  "022ad03dc34c2acb9359072d19b0b96d6d6f81c4ecf8d192334f6e2eaaab2743",
         x86_64_linux: "32057aab56cb00c3249c41147180f11c1db37e0867ad8bdfe740bdacf9bf1bea"

  url "https://github.com/thedavidweng/flickr-cli/releases/download/v#{version}/flickr_#{version}_#{os}_#{arch}.tar.gz"
  name "flickr"
  desc "Agent-friendly CLI for Flickr photo management, backup, upload, and API access"
  homepage "https://github.com/thedavidweng/flickr-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "flickr"
  generate_completions_from_executable "flickr", "completion"

  zap :not_required
end
